part of 'profile_bloc.dart';

// ============================================
// EVENTS
// ============================================

@freezed
class ProfileEvent with _$ProfileEvent {
  /// Mettre à jour le profil
  const factory ProfileEvent.updateProfile({required UserUpdate update}) =
      _UpdateProfile;

  /// Changer le mot de passe
  const factory ProfileEvent.changePassword({
    required String currentPassword,
    required String newPassword,
  }) = _ChangePassword;

  /// Uploader une photo de profil
  const factory ProfileEvent.uploadProfilePicture({required String imagePath}) =
      _UploadProfilePicture;
}
