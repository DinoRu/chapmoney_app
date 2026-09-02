import 'package:flutter/foundation.dart';

/// Configuration de l'API
class ApiConfig {
  ApiConfig._();

  // ========== CONFIGURATION DE BASE ==========

  /// URL de base de l'API
  /// TODO: Remplacez par votre URL de production
  static const String baseUrl = kDebugMode
      ? 'http://localhost:8000/api/v1' // Dev http://10.0.2.2:8000/api/v1
      : 'https://your-api.com/api/v1'; // Prod

  // ========== TIMEOUTS ==========

  /// Timeout pour la connexion
  static const Duration connectTimeout = Duration(seconds: 30);

  /// Timeout pour la réception des données
  static const Duration receiveTimeout = Duration(seconds: 30);

  /// Timeout pour l'envoi des données
  static const Duration sendTimeout = Duration(seconds: 30);

  // ========== RETRY POLICY ==========

  /// Nombre maximum de tentatives
  static const int maxRetries = 3;

  /// Délai initial entre les tentatives (backoff exponentiel)
  static const Duration initialRetryDelay = Duration(seconds: 1);

  /// Codes de statut qui déclenchent un retry
  static const List<int> retryStatusCodes = [408, 429, 500, 502, 503, 504];

  // ========== HEADERS ==========

  /// Headers par défaut
  static const Map<String, String> defaultHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  // ========== ENDPOINTS ==========

  /// Endpoints d'authentification
  static const String authSignUp = '/users/sign-up';
  static const String authLogin = '/users/login';
  static const String authUserInfo = '/users/user-info';
  static const String authRefreshToken = '/users/refresh-token';
  static const String authLogout = '/users/logout';

  // ========== STORAGE KEYS ==========

  /// Clé pour le token d'accès
  static const String accessTokenKey = 'access_token';

  /// Clé pour le token de rafraîchissement
  static const String refreshTokenKey = 'refresh_token';

  /// Clé pour les données utilisateur
  static const String userKey = 'user_data';

  // ========== LOGGING ==========

  /// Activer les logs (automatiquement désactivé en production)
  static bool get enableLogging => kDebugMode;

  /// Activer les logs détaillés (body, headers, etc.)
  static bool get enableVerboseLogging => kDebugMode;

  // ========== CACHE ==========

  /// Durée de cache par défaut
  static const Duration defaultCacheDuration = Duration(minutes: 5);

  /// Taille maximale du cache (en MB)
  static const int maxCacheSize = 50;

  // ========== CERTIFICATS SSL (Pour production) ==========

  /// Activer la validation SSL
  static const bool validateSsl = !kDebugMode;

  /// Liste des certificats autorisés (pinning SSL)
  static const List<String> trustedCertificates = [
    // Ajoutez vos certificats ici pour le SSL pinning
  ];
}
