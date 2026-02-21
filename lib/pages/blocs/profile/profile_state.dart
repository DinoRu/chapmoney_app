part of 'profile_bloc.dart';
// ============================================
// STATES
// ============================================

@freezed
class ProfileState with _$ProfileState {
  /// État initial
  const factory ProfileState.initial() = _Initial;

  /// Chargement
  const factory ProfileState.loading() = ProfileLoading;

  /// Succès de la mise à jour
  const factory ProfileState.success({required User user}) = _Success;

  /// Mot de passe changé
  const factory ProfileState.passwordChanged() = _PasswordChanged;

  /// Erreur
  const factory ProfileState.error({required String message}) = _Error;
}
