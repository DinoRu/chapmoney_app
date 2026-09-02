import 'package:freezed_annotation/freezed_annotation.dart';

part 'models.freezed.dart';
part 'models.g.dart';

/// Rôles utilisateur
enum UserRole {
  @JsonValue('admin')
  admin,
  @JsonValue('user')
  user,
  @JsonValue('agent')
  agent,
}

/// Modèle utilisateur
@freezed
class User with _$User {
  const factory User({
    required String id,
    @JsonKey(name: 'full_name') required String fullName,
    required String phone,
    required String email,
    String? country,
    @JsonKey(name: 'profile_picture_url') String? profilePictureUrl,
    required UserRole role,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

/// Modèle pour la création d'utilisateur (inscription)
@freezed
class UserCreate with _$UserCreate {
  const factory UserCreate({
    @JsonKey(name: 'full_name') required String fullName,
    required String phone,
    required String email,
    required String password,
    String? country,
    @JsonKey(name: 'profile_picture_url') String? profilePictureUrl,
    @JsonKey(name: 'referral_code') String? referralCode,
    @Default(UserRole.user) UserRole role,
  }) = _UserCreate;

  factory UserCreate.fromJson(Map<String, dynamic> json) =>
      _$UserCreateFromJson(json);
}

/// Modèle pour la connexion
@freezed
class UserLogin with _$UserLogin {
  const factory UserLogin({
    required String credential,
    required String password,
  }) = _UserLogin;

  factory UserLogin.fromJson(Map<String, dynamic> json) =>
      _$UserLoginFromJson(json);
}

/// Modèle utilisateur avec tokens
@freezed
class UserWithToken with _$UserWithToken {
  const factory UserWithToken({
    required String id,
    @JsonKey(name: 'full_name') required String fullName,
    required String phone,
    required String email,
    String? country,
    @JsonKey(name: 'profile_picture_url') String? profilePictureUrl,
    required UserRole role,
    @JsonKey(name: 'referral_code') String? referralCode,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    @JsonKey(name: 'access_token') required String accessToken,
    @JsonKey(name: 'refresh_token') required String refreshToken,
    @JsonKey(name: 'token_type') @Default('bearer') String tokenType,
  }) = _UserWithToken;

  const UserWithToken._();

  /// Convertir en User
  User get user => User(
    id: id,
    fullName: fullName,
    phone: phone,
    email: email,
    country: country,
    profilePictureUrl: profilePictureUrl,
    role: role,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );

  factory UserWithToken.fromJson(Map<String, dynamic> json) =>
      _$UserWithTokenFromJson(json);
}

/// Modèle pour la mise à jour d'utilisateur
@freezed
class UserUpdate with _$UserUpdate {
  const factory UserUpdate({
    @JsonKey(name: 'full_name') String? fullName,
    String? country,
    @JsonKey(name: 'profile_picture_url') String? profilePictureUrl,
  }) = _UserUpdate;

  factory UserUpdate.fromJson(Map<String, dynamic> json) =>
      _$UserUpdateFromJson(json);
}

/// Modèle pour les erreurs API
@freezed
class ApiError with _$ApiError {
  const factory ApiError({
    required String message,
    int? statusCode,
    String? detail,
  }) = _ApiError;

  const ApiError._();

  factory ApiError.fromJson(Map<String, dynamic> json) =>
      _$ApiErrorFromJson(json);

  /// Créer une ApiError depuis une réponse Dio
  factory ApiError.fromDioError(dynamic error, int? statusCode) {
    if (error is Map<String, dynamic>) {
      return ApiError(
        message:
            error['detail'] as String? ??
            error['message'] as String? ??
            'Une erreur est survenue',
        statusCode: statusCode,
        detail: error['detail'] as String?,
      );
    }
    return ApiError(message: error.toString(), statusCode: statusCode);
  }

  @override
  String toString() => message;
}

/// Modèle pour le refresh token request
@freezed
class RefreshTokenRequest with _$RefreshTokenRequest {
  const factory RefreshTokenRequest({
    @JsonKey(name: 'refresh_token') required String refreshToken,
  }) = _RefreshTokenRequest;

  factory RefreshTokenRequest.fromJson(Map<String, dynamic> json) =>
      _$RefreshTokenRequestFromJson(json);
}

/// Modèle pour le refresh token response
@freezed
class RefreshTokenResponse with _$RefreshTokenResponse {
  const factory RefreshTokenResponse({
    @JsonKey(name: 'access_token') required String accessToken,
  }) = _RefreshTokenResponse;

  factory RefreshTokenResponse.fromJson(Map<String, dynamic> json) =>
      _$RefreshTokenResponseFromJson(json);
}
