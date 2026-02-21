import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

import '../../core/api/api_client.dart';
import '../../core/api/api_config.dart';
import '../../core/api/api_exceptions.dart';
import '../models/models.dart';

/// Repository pour l'authentification utilisant ApiClient
class AuthRepository {
  final ApiClient _apiClient;
  final SharedPreferences _prefs;

  AuthRepository({
    required ApiClient apiClient,
    required SharedPreferences prefs,
  }) : _apiClient = apiClient,
       _prefs = prefs;

  // ========== AUTHENTIFICATION ==========

  /// Inscription d'un nouvel utilisateur
  Future<User> signUp(UserCreate userCreate) async {
    try {
      final response = await _apiClient.post(
        ApiConfig.authSignUp,
        data: userCreate.toJson(),
      );

      debugPrint('Sign up response: ${response.data}');
      return User.fromJson(response.data as Map<String, dynamic>);
    } on ApiException {
      rethrow;
    } catch (e) {
      debugPrint('Unexpected sign up error: $e');
      throw const ApiException(
        message: 'Une erreur inattendue est survenue',
        type: ApiErrorType.unknown,
      );
    }
  }

  /// Connexion d'un utilisateur
  Future<UserWithToken> login(UserLogin userLogin) async {
    try {
      final response = await _apiClient.post(
        ApiConfig.authLogin,
        data: userLogin.toJson(),
      );

      debugPrint('Login response: ${response.data}');
      final userWithToken = UserWithToken.fromJson(
        response.data as Map<String, dynamic>,
      );

      // Sauvegarder les tokens et les données utilisateur
      await saveTokens(
        accessToken: userWithToken.accessToken,
        refreshToken: userWithToken.refreshToken,
      );
      await saveUser(userWithToken.user);

      return userWithToken;
    } on ApiException {
      rethrow;
    } catch (e) {
      debugPrint('Unexpected login error: $e');
      throw const ApiException(
        message: 'Une erreur inattendue est survenue',
        type: ApiErrorType.unknown,
      );
    }
  }

  /// Déconnexion de l'utilisateur
  Future<void> logout() async {
    try {
      // Optionnel: Appeler l'API pour invalider le token côté serveur
      // await _apiClient.post(ApiConfig.authLogout);

      // Nettoyer les données locales
      await _prefs.remove(ApiConfig.accessTokenKey);
      await _prefs.remove(ApiConfig.refreshTokenKey);
      await _prefs.remove(ApiConfig.userKey);

      // Nettoyer le cache API
      _apiClient.clearCache();

      debugPrint('✅ Logout successful');
    } catch (e) {
      debugPrint('Logout error: $e');
      // On nettoie quand même les données locales même en cas d'erreur
      await _prefs.remove(ApiConfig.accessTokenKey);
      await _prefs.remove(ApiConfig.refreshTokenKey);
      await _prefs.remove(ApiConfig.userKey);
    }
  }

  /// Récupérer les informations de l'utilisateur connecté
  Future<User> getUserInfo() async {
    try {
      final response = await _apiClient.get(
        ApiConfig.authUserInfo,
        useCache: false, // Ne pas cacher les infos utilisateur
      );

      debugPrint('User info response: ${response.data}');
      final user = User.fromJson(response.data as Map<String, dynamic>);
      await saveUser(user);
      return user;
    } on ApiException {
      rethrow;
    } catch (e) {
      debugPrint('Unexpected get user info error: $e');
      throw const ApiException(
        message: 'Une erreur inattendue est survenue',
        type: ApiErrorType.unknown,
      );
    }
  }

  /// Rafraîchir le access token
  Future<String> refreshAccessToken() async {
    try {
      final refreshToken = getRefreshToken();
      if (refreshToken == null) {
        throw const ApiException.unauthorized(
          message: 'Aucun refresh token disponible',
        );
      }

      final request = RefreshTokenRequest(refreshToken: refreshToken);
      final response = await _apiClient.post(
        ApiConfig.authRefreshToken,
        data: request.toJson(),
      );

      debugPrint('Refresh token response: ${response.data}');
      final refreshResponse = RefreshTokenResponse.fromJson(
        response.data as Map<String, dynamic>,
      );

      // Sauvegarder le nouveau token
      await saveAccessToken(refreshResponse.accessToken);
      debugPrint('✅ Access token refreshed');

      return refreshResponse.accessToken;
    } on ApiException {
      rethrow;
    } catch (e) {
      debugPrint('Unexpected refresh token error: $e');
      throw const ApiException.unauthorized(
        message: 'Impossible de rafraîchir le token',
      );
    }
  }

  /// Mettre à jour le profil utilisateur
  Future<User> updateUser(UserUpdate userUpdate) async {
    try {
      final user = getSavedUser();
      if (user == null) {
        throw const ApiException(
          message: 'Utilisateur non trouvé',
          type: ApiErrorType.unknown,
        );
      }

      final response = await _apiClient.patch(
        '/auth/${user.id}',
        data: userUpdate.toJson(),
      );

      debugPrint('Update user response: ${response.data}');
      final updatedUser = User.fromJson(response.data as Map<String, dynamic>);
      await saveUser(updatedUser);
      return updatedUser;
    } on ApiException {
      rethrow;
    } catch (e) {
      debugPrint('Unexpected update user error: $e');
      throw const ApiException(
        message: 'Une erreur inattendue est survenue',
        type: ApiErrorType.unknown,
      );
    }
  }

  /// Supprimer le compte utilisateur
  Future<void> deleteUser() async {
    try {
      final user = getSavedUser();
      if (user == null) {
        throw const ApiException(
          message: 'Utilisateur non trouvé',
          type: ApiErrorType.unknown,
        );
      }

      await _apiClient.delete('/auth/${user.id}');
      await logout();
      debugPrint('✅ User deleted');
    } on ApiException {
      rethrow;
    } catch (e) {
      debugPrint('Unexpected delete user error: $e');
      throw const ApiException(
        message: 'Une erreur inattendue est survenue',
        type: ApiErrorType.unknown,
      );
    }
  }

  // ========== STOCKAGE LOCAL ==========

  /// Sauvegarder les tokens
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await _prefs.setString(ApiConfig.accessTokenKey, accessToken);
    await _prefs.setString(ApiConfig.refreshTokenKey, refreshToken);
    debugPrint('💾 Tokens saved');
  }

  /// Sauvegarder uniquement l'access token
  Future<void> saveAccessToken(String token) async {
    await _prefs.setString(ApiConfig.accessTokenKey, token);
    debugPrint('💾 Access token saved');
  }

  /// Récupérer l'access token
  String? getAccessToken() {
    return _prefs.getString(ApiConfig.accessTokenKey);
  }

  /// Récupérer le refresh token
  String? getRefreshToken() {
    return _prefs.getString(ApiConfig.refreshTokenKey);
  }

  /// Sauvegarder les données utilisateur
  Future<void> saveUser(User user) async {
    final userJson = jsonEncode(user.toJson());
    await _prefs.setString(ApiConfig.userKey, userJson);
    debugPrint('💾 User data saved');
  }

  /// Récupérer les données utilisateur sauvegardées
  User? getSavedUser() {
    try {
      final userString = _prefs.getString(ApiConfig.userKey);
      if (userString == null) return null;
      final userMap = jsonDecode(userString) as Map<String, dynamic>;
      return User.fromJson(userMap);
    } catch (e) {
      debugPrint('Error getting saved user: $e');
      return null;
    }
  }

  /// Vérifier si l'utilisateur est connecté
  bool isLoggedIn() {
    final token = getAccessToken();
    final hasToken = token != null && token.isNotEmpty;
    debugPrint('🔍 Is logged in: $hasToken');
    return hasToken;
  }

  // ========== FACTORY ==========

  /// Factory pour créer une instance d'AuthRepository avec ApiClient configuré
  static Future<AuthRepository> create() async {
    final prefs = await SharedPreferences.getInstance();

    // Créer une instance temporaire pour accéder aux méthodes
    final tempRepo = AuthRepository(
      apiClient: ApiClient(
        getAccessToken: () async => null,
        refreshToken: () async => '',
        onRefreshFailed: () async {},
      ),
      prefs: prefs,
    );

    // Créer l'ApiClient avec la configuration complète
    final apiClient = ApiClientBuilder()
        .withAccessToken(() async => tempRepo.getAccessToken())
        .withRefreshToken(() async => await tempRepo.refreshAccessToken())
        .onRefreshFailed(() async => await tempRepo.logout())
        .enableVerboseLogging() // Activer en debug seulement
        // .enableCache() // Décommenter si vous voulez le cache
        .build();

    // Retourner le repository avec le bon ApiClient
    return AuthRepository(apiClient: apiClient, prefs: prefs);
  }
}
