import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/api/api_exceptions.dart';
import '../../../data/models/models.dart';
import '../../../data/repositories/auth_repository.dart';

part 'profile_event.dart';
part 'profile_state.dart';
part 'profile_bloc.freezed.dart';

/// BLoC pour gérer le profil utilisateur
class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final AuthRepository _authRepository;

  ProfileBloc({required AuthRepository authRepository})
    : _authRepository = authRepository,
      super(const ProfileState.initial()) {
    on<ProfileEvent>((event, emit) async {
      await event.map(
        updateProfile: (e) => _onUpdateProfile(e, emit),
        changePassword: (e) => _onChangePassword(e, emit),
        uploadProfilePicture: (e) => _onUploadProfilePicture(e, emit),
      );
    });
  }

  /// Mettre à jour le profil
  Future<void> _onUpdateProfile(
    _UpdateProfile event,
    Emitter<ProfileState> emit,
  ) async {
    try {
      emit(const ProfileState.loading());

      debugPrint('📡 Updating profile...');

      final updatedUser = await _authRepository.updateUser(event.update);

      debugPrint('✅ Profile updated successfully');
      emit(ProfileState.success(user: updatedUser));
    } on ApiException catch (e) {
      debugPrint('❌ Update profile error: ${e.message}');
      emit(ProfileState.error(message: e.message));
    } catch (e) {
      debugPrint('❌ Unexpected update profile error: $e');
      emit(
        ProfileState.error(message: 'Impossible de mettre à jour le profil'),
      );
    }
  }

  /// Changer le mot de passe
  Future<void> _onChangePassword(
    _ChangePassword event,
    Emitter<ProfileState> emit,
  ) async {
    try {
      emit(const ProfileState.loading());

      debugPrint('📡 Changing password...');

      // TODO: Implémenter l'appel API pour changer le mot de passe
      // await _authRepository.changePassword(
      //   currentPassword: event.currentPassword,
      //   newPassword: event.newPassword,
      // );

      // Pour l'instant, simuler un délai
      await Future.delayed(const Duration(seconds: 1));

      debugPrint('✅ Password changed successfully');
      emit(const ProfileState.passwordChanged());
    } on ApiException catch (e) {
      debugPrint('❌ Change password error: ${e.message}');
      emit(ProfileState.error(message: e.message));
    } catch (e) {
      debugPrint('❌ Unexpected change password error: $e');
      emit(
        ProfileState.error(message: 'Impossible de changer le mot de passe'),
      );
    }
  }

  /// Uploader une photo de profil
  Future<void> _onUploadProfilePicture(
    _UploadProfilePicture event,
    Emitter<ProfileState> emit,
  ) async {
    try {
      emit(const ProfileState.loading());

      debugPrint('📡 Uploading profile picture...');

      // TODO: Implémenter l'upload d'image
      // final imageUrl = await _authRepository.uploadProfilePicture(event.imagePath);
      // final updatedUser = await _authRepository.updateUser(
      //   UserUpdate(profilePictureUrl: imageUrl),
      // );

      // Pour l'instant, simuler un délai
      await Future.delayed(const Duration(seconds: 2));

      debugPrint('✅ Profile picture uploaded successfully');
      // emit(ProfileState.success(user: updatedUser));
    } on ApiException catch (e) {
      debugPrint('❌ Upload profile picture error: ${e.message}');
      emit(ProfileState.error(message: e.message));
    } catch (e) {
      debugPrint('❌ Unexpected upload profile picture error: $e');
      emit(ProfileState.error(message: 'Impossible d\'uploader l\'image'));
    }
  }
}
