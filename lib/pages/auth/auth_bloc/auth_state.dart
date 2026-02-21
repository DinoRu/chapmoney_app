import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../data/models/models.dart';

part 'auth_state.freezed.dart';

/// États d'authentification
@freezed
class AuthState with _$AuthState {
  /// État initial (chargement)
  const factory AuthState.initial() = AuthInitial;

  /// Chargement en cours
  const factory AuthState.loading() = AuthLoading;

  /// Utilisateur authentifié
  const factory AuthState.authenticated(User user) = AuthAuthenticated;

  /// Utilisateur non authentifié
  const factory AuthState.unauthenticated() = AuthUnauthenticated;

  /// Erreur d'authentification
  const factory AuthState.error(String message) = AuthError;

  /// Inscription réussie (mais pas encore connecté)
  const factory AuthState.signUpSuccess(User user) = AuthSignUpSuccess;
}
