import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../data/models/models.dart';

part 'auth_event.freezed.dart';

/// Événements d'authentification
@freezed
class AuthEvent with _$AuthEvent {
  /// Vérifier le statut d'authentification au démarrage
  const factory AuthEvent.checkRequested() = AuthCheckRequested;

  /// Connexion
  const factory AuthEvent.loginRequested({required UserLogin userLogin}) =
      AuthLoginRequested;

  /// Inscription
  const factory AuthEvent.signUpRequested({required UserCreate userCreate}) =
      AuthSignUpRequested;

  /// Déconnexion
  const factory AuthEvent.logoutRequested() = AuthLogoutRequested;

  /// Rafraîchir les infos utilisateur
  const factory AuthEvent.userRefreshRequested() = AuthUserRefreshRequested;

  /// Rafraîchir le token
  const factory AuthEvent.tokenRefreshRequested() = AuthTokenRefreshRequested;
}
