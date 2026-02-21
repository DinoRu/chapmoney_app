// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$AuthEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkRequested,
    required TResult Function(UserLogin userLogin) loginRequested,
    required TResult Function(UserCreate userCreate) signUpRequested,
    required TResult Function() logoutRequested,
    required TResult Function() userRefreshRequested,
    required TResult Function() tokenRefreshRequested,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkRequested,
    TResult? Function(UserLogin userLogin)? loginRequested,
    TResult? Function(UserCreate userCreate)? signUpRequested,
    TResult? Function()? logoutRequested,
    TResult? Function()? userRefreshRequested,
    TResult? Function()? tokenRefreshRequested,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkRequested,
    TResult Function(UserLogin userLogin)? loginRequested,
    TResult Function(UserCreate userCreate)? signUpRequested,
    TResult Function()? logoutRequested,
    TResult Function()? userRefreshRequested,
    TResult Function()? tokenRefreshRequested,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthCheckRequested value) checkRequested,
    required TResult Function(AuthLoginRequested value) loginRequested,
    required TResult Function(AuthSignUpRequested value) signUpRequested,
    required TResult Function(AuthLogoutRequested value) logoutRequested,
    required TResult Function(AuthUserRefreshRequested value)
    userRefreshRequested,
    required TResult Function(AuthTokenRefreshRequested value)
    tokenRefreshRequested,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthCheckRequested value)? checkRequested,
    TResult? Function(AuthLoginRequested value)? loginRequested,
    TResult? Function(AuthSignUpRequested value)? signUpRequested,
    TResult? Function(AuthLogoutRequested value)? logoutRequested,
    TResult? Function(AuthUserRefreshRequested value)? userRefreshRequested,
    TResult? Function(AuthTokenRefreshRequested value)? tokenRefreshRequested,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthCheckRequested value)? checkRequested,
    TResult Function(AuthLoginRequested value)? loginRequested,
    TResult Function(AuthSignUpRequested value)? signUpRequested,
    TResult Function(AuthLogoutRequested value)? logoutRequested,
    TResult Function(AuthUserRefreshRequested value)? userRefreshRequested,
    TResult Function(AuthTokenRefreshRequested value)? tokenRefreshRequested,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthEventCopyWith<$Res> {
  factory $AuthEventCopyWith(AuthEvent value, $Res Function(AuthEvent) then) =
      _$AuthEventCopyWithImpl<$Res, AuthEvent>;
}

/// @nodoc
class _$AuthEventCopyWithImpl<$Res, $Val extends AuthEvent>
    implements $AuthEventCopyWith<$Res> {
  _$AuthEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$AuthCheckRequestedImplCopyWith<$Res> {
  factory _$$AuthCheckRequestedImplCopyWith(
    _$AuthCheckRequestedImpl value,
    $Res Function(_$AuthCheckRequestedImpl) then,
  ) = __$$AuthCheckRequestedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AuthCheckRequestedImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$AuthCheckRequestedImpl>
    implements _$$AuthCheckRequestedImplCopyWith<$Res> {
  __$$AuthCheckRequestedImplCopyWithImpl(
    _$AuthCheckRequestedImpl _value,
    $Res Function(_$AuthCheckRequestedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$AuthCheckRequestedImpl implements AuthCheckRequested {
  const _$AuthCheckRequestedImpl();

  @override
  String toString() {
    return 'AuthEvent.checkRequested()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$AuthCheckRequestedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkRequested,
    required TResult Function(UserLogin userLogin) loginRequested,
    required TResult Function(UserCreate userCreate) signUpRequested,
    required TResult Function() logoutRequested,
    required TResult Function() userRefreshRequested,
    required TResult Function() tokenRefreshRequested,
  }) {
    return checkRequested();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkRequested,
    TResult? Function(UserLogin userLogin)? loginRequested,
    TResult? Function(UserCreate userCreate)? signUpRequested,
    TResult? Function()? logoutRequested,
    TResult? Function()? userRefreshRequested,
    TResult? Function()? tokenRefreshRequested,
  }) {
    return checkRequested?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkRequested,
    TResult Function(UserLogin userLogin)? loginRequested,
    TResult Function(UserCreate userCreate)? signUpRequested,
    TResult Function()? logoutRequested,
    TResult Function()? userRefreshRequested,
    TResult Function()? tokenRefreshRequested,
    required TResult orElse(),
  }) {
    if (checkRequested != null) {
      return checkRequested();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthCheckRequested value) checkRequested,
    required TResult Function(AuthLoginRequested value) loginRequested,
    required TResult Function(AuthSignUpRequested value) signUpRequested,
    required TResult Function(AuthLogoutRequested value) logoutRequested,
    required TResult Function(AuthUserRefreshRequested value)
    userRefreshRequested,
    required TResult Function(AuthTokenRefreshRequested value)
    tokenRefreshRequested,
  }) {
    return checkRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthCheckRequested value)? checkRequested,
    TResult? Function(AuthLoginRequested value)? loginRequested,
    TResult? Function(AuthSignUpRequested value)? signUpRequested,
    TResult? Function(AuthLogoutRequested value)? logoutRequested,
    TResult? Function(AuthUserRefreshRequested value)? userRefreshRequested,
    TResult? Function(AuthTokenRefreshRequested value)? tokenRefreshRequested,
  }) {
    return checkRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthCheckRequested value)? checkRequested,
    TResult Function(AuthLoginRequested value)? loginRequested,
    TResult Function(AuthSignUpRequested value)? signUpRequested,
    TResult Function(AuthLogoutRequested value)? logoutRequested,
    TResult Function(AuthUserRefreshRequested value)? userRefreshRequested,
    TResult Function(AuthTokenRefreshRequested value)? tokenRefreshRequested,
    required TResult orElse(),
  }) {
    if (checkRequested != null) {
      return checkRequested(this);
    }
    return orElse();
  }
}

abstract class AuthCheckRequested implements AuthEvent {
  const factory AuthCheckRequested() = _$AuthCheckRequestedImpl;
}

/// @nodoc
abstract class _$$AuthLoginRequestedImplCopyWith<$Res> {
  factory _$$AuthLoginRequestedImplCopyWith(
    _$AuthLoginRequestedImpl value,
    $Res Function(_$AuthLoginRequestedImpl) then,
  ) = __$$AuthLoginRequestedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({UserLogin userLogin});

  $UserLoginCopyWith<$Res> get userLogin;
}

/// @nodoc
class __$$AuthLoginRequestedImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$AuthLoginRequestedImpl>
    implements _$$AuthLoginRequestedImplCopyWith<$Res> {
  __$$AuthLoginRequestedImplCopyWithImpl(
    _$AuthLoginRequestedImpl _value,
    $Res Function(_$AuthLoginRequestedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? userLogin = null}) {
    return _then(
      _$AuthLoginRequestedImpl(
        userLogin: null == userLogin
            ? _value.userLogin
            : userLogin // ignore: cast_nullable_to_non_nullable
                  as UserLogin,
      ),
    );
  }

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserLoginCopyWith<$Res> get userLogin {
    return $UserLoginCopyWith<$Res>(_value.userLogin, (value) {
      return _then(_value.copyWith(userLogin: value));
    });
  }
}

/// @nodoc

class _$AuthLoginRequestedImpl implements AuthLoginRequested {
  const _$AuthLoginRequestedImpl({required this.userLogin});

  @override
  final UserLogin userLogin;

  @override
  String toString() {
    return 'AuthEvent.loginRequested(userLogin: $userLogin)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthLoginRequestedImpl &&
            (identical(other.userLogin, userLogin) ||
                other.userLogin == userLogin));
  }

  @override
  int get hashCode => Object.hash(runtimeType, userLogin);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthLoginRequestedImplCopyWith<_$AuthLoginRequestedImpl> get copyWith =>
      __$$AuthLoginRequestedImplCopyWithImpl<_$AuthLoginRequestedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkRequested,
    required TResult Function(UserLogin userLogin) loginRequested,
    required TResult Function(UserCreate userCreate) signUpRequested,
    required TResult Function() logoutRequested,
    required TResult Function() userRefreshRequested,
    required TResult Function() tokenRefreshRequested,
  }) {
    return loginRequested(userLogin);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkRequested,
    TResult? Function(UserLogin userLogin)? loginRequested,
    TResult? Function(UserCreate userCreate)? signUpRequested,
    TResult? Function()? logoutRequested,
    TResult? Function()? userRefreshRequested,
    TResult? Function()? tokenRefreshRequested,
  }) {
    return loginRequested?.call(userLogin);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkRequested,
    TResult Function(UserLogin userLogin)? loginRequested,
    TResult Function(UserCreate userCreate)? signUpRequested,
    TResult Function()? logoutRequested,
    TResult Function()? userRefreshRequested,
    TResult Function()? tokenRefreshRequested,
    required TResult orElse(),
  }) {
    if (loginRequested != null) {
      return loginRequested(userLogin);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthCheckRequested value) checkRequested,
    required TResult Function(AuthLoginRequested value) loginRequested,
    required TResult Function(AuthSignUpRequested value) signUpRequested,
    required TResult Function(AuthLogoutRequested value) logoutRequested,
    required TResult Function(AuthUserRefreshRequested value)
    userRefreshRequested,
    required TResult Function(AuthTokenRefreshRequested value)
    tokenRefreshRequested,
  }) {
    return loginRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthCheckRequested value)? checkRequested,
    TResult? Function(AuthLoginRequested value)? loginRequested,
    TResult? Function(AuthSignUpRequested value)? signUpRequested,
    TResult? Function(AuthLogoutRequested value)? logoutRequested,
    TResult? Function(AuthUserRefreshRequested value)? userRefreshRequested,
    TResult? Function(AuthTokenRefreshRequested value)? tokenRefreshRequested,
  }) {
    return loginRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthCheckRequested value)? checkRequested,
    TResult Function(AuthLoginRequested value)? loginRequested,
    TResult Function(AuthSignUpRequested value)? signUpRequested,
    TResult Function(AuthLogoutRequested value)? logoutRequested,
    TResult Function(AuthUserRefreshRequested value)? userRefreshRequested,
    TResult Function(AuthTokenRefreshRequested value)? tokenRefreshRequested,
    required TResult orElse(),
  }) {
    if (loginRequested != null) {
      return loginRequested(this);
    }
    return orElse();
  }
}

abstract class AuthLoginRequested implements AuthEvent {
  const factory AuthLoginRequested({required final UserLogin userLogin}) =
      _$AuthLoginRequestedImpl;

  UserLogin get userLogin;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthLoginRequestedImplCopyWith<_$AuthLoginRequestedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AuthSignUpRequestedImplCopyWith<$Res> {
  factory _$$AuthSignUpRequestedImplCopyWith(
    _$AuthSignUpRequestedImpl value,
    $Res Function(_$AuthSignUpRequestedImpl) then,
  ) = __$$AuthSignUpRequestedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({UserCreate userCreate});

  $UserCreateCopyWith<$Res> get userCreate;
}

/// @nodoc
class __$$AuthSignUpRequestedImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$AuthSignUpRequestedImpl>
    implements _$$AuthSignUpRequestedImplCopyWith<$Res> {
  __$$AuthSignUpRequestedImplCopyWithImpl(
    _$AuthSignUpRequestedImpl _value,
    $Res Function(_$AuthSignUpRequestedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? userCreate = null}) {
    return _then(
      _$AuthSignUpRequestedImpl(
        userCreate: null == userCreate
            ? _value.userCreate
            : userCreate // ignore: cast_nullable_to_non_nullable
                  as UserCreate,
      ),
    );
  }

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserCreateCopyWith<$Res> get userCreate {
    return $UserCreateCopyWith<$Res>(_value.userCreate, (value) {
      return _then(_value.copyWith(userCreate: value));
    });
  }
}

/// @nodoc

class _$AuthSignUpRequestedImpl implements AuthSignUpRequested {
  const _$AuthSignUpRequestedImpl({required this.userCreate});

  @override
  final UserCreate userCreate;

  @override
  String toString() {
    return 'AuthEvent.signUpRequested(userCreate: $userCreate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthSignUpRequestedImpl &&
            (identical(other.userCreate, userCreate) ||
                other.userCreate == userCreate));
  }

  @override
  int get hashCode => Object.hash(runtimeType, userCreate);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthSignUpRequestedImplCopyWith<_$AuthSignUpRequestedImpl> get copyWith =>
      __$$AuthSignUpRequestedImplCopyWithImpl<_$AuthSignUpRequestedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkRequested,
    required TResult Function(UserLogin userLogin) loginRequested,
    required TResult Function(UserCreate userCreate) signUpRequested,
    required TResult Function() logoutRequested,
    required TResult Function() userRefreshRequested,
    required TResult Function() tokenRefreshRequested,
  }) {
    return signUpRequested(userCreate);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkRequested,
    TResult? Function(UserLogin userLogin)? loginRequested,
    TResult? Function(UserCreate userCreate)? signUpRequested,
    TResult? Function()? logoutRequested,
    TResult? Function()? userRefreshRequested,
    TResult? Function()? tokenRefreshRequested,
  }) {
    return signUpRequested?.call(userCreate);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkRequested,
    TResult Function(UserLogin userLogin)? loginRequested,
    TResult Function(UserCreate userCreate)? signUpRequested,
    TResult Function()? logoutRequested,
    TResult Function()? userRefreshRequested,
    TResult Function()? tokenRefreshRequested,
    required TResult orElse(),
  }) {
    if (signUpRequested != null) {
      return signUpRequested(userCreate);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthCheckRequested value) checkRequested,
    required TResult Function(AuthLoginRequested value) loginRequested,
    required TResult Function(AuthSignUpRequested value) signUpRequested,
    required TResult Function(AuthLogoutRequested value) logoutRequested,
    required TResult Function(AuthUserRefreshRequested value)
    userRefreshRequested,
    required TResult Function(AuthTokenRefreshRequested value)
    tokenRefreshRequested,
  }) {
    return signUpRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthCheckRequested value)? checkRequested,
    TResult? Function(AuthLoginRequested value)? loginRequested,
    TResult? Function(AuthSignUpRequested value)? signUpRequested,
    TResult? Function(AuthLogoutRequested value)? logoutRequested,
    TResult? Function(AuthUserRefreshRequested value)? userRefreshRequested,
    TResult? Function(AuthTokenRefreshRequested value)? tokenRefreshRequested,
  }) {
    return signUpRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthCheckRequested value)? checkRequested,
    TResult Function(AuthLoginRequested value)? loginRequested,
    TResult Function(AuthSignUpRequested value)? signUpRequested,
    TResult Function(AuthLogoutRequested value)? logoutRequested,
    TResult Function(AuthUserRefreshRequested value)? userRefreshRequested,
    TResult Function(AuthTokenRefreshRequested value)? tokenRefreshRequested,
    required TResult orElse(),
  }) {
    if (signUpRequested != null) {
      return signUpRequested(this);
    }
    return orElse();
  }
}

abstract class AuthSignUpRequested implements AuthEvent {
  const factory AuthSignUpRequested({required final UserCreate userCreate}) =
      _$AuthSignUpRequestedImpl;

  UserCreate get userCreate;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthSignUpRequestedImplCopyWith<_$AuthSignUpRequestedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AuthLogoutRequestedImplCopyWith<$Res> {
  factory _$$AuthLogoutRequestedImplCopyWith(
    _$AuthLogoutRequestedImpl value,
    $Res Function(_$AuthLogoutRequestedImpl) then,
  ) = __$$AuthLogoutRequestedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AuthLogoutRequestedImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$AuthLogoutRequestedImpl>
    implements _$$AuthLogoutRequestedImplCopyWith<$Res> {
  __$$AuthLogoutRequestedImplCopyWithImpl(
    _$AuthLogoutRequestedImpl _value,
    $Res Function(_$AuthLogoutRequestedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$AuthLogoutRequestedImpl implements AuthLogoutRequested {
  const _$AuthLogoutRequestedImpl();

  @override
  String toString() {
    return 'AuthEvent.logoutRequested()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthLogoutRequestedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkRequested,
    required TResult Function(UserLogin userLogin) loginRequested,
    required TResult Function(UserCreate userCreate) signUpRequested,
    required TResult Function() logoutRequested,
    required TResult Function() userRefreshRequested,
    required TResult Function() tokenRefreshRequested,
  }) {
    return logoutRequested();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkRequested,
    TResult? Function(UserLogin userLogin)? loginRequested,
    TResult? Function(UserCreate userCreate)? signUpRequested,
    TResult? Function()? logoutRequested,
    TResult? Function()? userRefreshRequested,
    TResult? Function()? tokenRefreshRequested,
  }) {
    return logoutRequested?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkRequested,
    TResult Function(UserLogin userLogin)? loginRequested,
    TResult Function(UserCreate userCreate)? signUpRequested,
    TResult Function()? logoutRequested,
    TResult Function()? userRefreshRequested,
    TResult Function()? tokenRefreshRequested,
    required TResult orElse(),
  }) {
    if (logoutRequested != null) {
      return logoutRequested();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthCheckRequested value) checkRequested,
    required TResult Function(AuthLoginRequested value) loginRequested,
    required TResult Function(AuthSignUpRequested value) signUpRequested,
    required TResult Function(AuthLogoutRequested value) logoutRequested,
    required TResult Function(AuthUserRefreshRequested value)
    userRefreshRequested,
    required TResult Function(AuthTokenRefreshRequested value)
    tokenRefreshRequested,
  }) {
    return logoutRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthCheckRequested value)? checkRequested,
    TResult? Function(AuthLoginRequested value)? loginRequested,
    TResult? Function(AuthSignUpRequested value)? signUpRequested,
    TResult? Function(AuthLogoutRequested value)? logoutRequested,
    TResult? Function(AuthUserRefreshRequested value)? userRefreshRequested,
    TResult? Function(AuthTokenRefreshRequested value)? tokenRefreshRequested,
  }) {
    return logoutRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthCheckRequested value)? checkRequested,
    TResult Function(AuthLoginRequested value)? loginRequested,
    TResult Function(AuthSignUpRequested value)? signUpRequested,
    TResult Function(AuthLogoutRequested value)? logoutRequested,
    TResult Function(AuthUserRefreshRequested value)? userRefreshRequested,
    TResult Function(AuthTokenRefreshRequested value)? tokenRefreshRequested,
    required TResult orElse(),
  }) {
    if (logoutRequested != null) {
      return logoutRequested(this);
    }
    return orElse();
  }
}

abstract class AuthLogoutRequested implements AuthEvent {
  const factory AuthLogoutRequested() = _$AuthLogoutRequestedImpl;
}

/// @nodoc
abstract class _$$AuthUserRefreshRequestedImplCopyWith<$Res> {
  factory _$$AuthUserRefreshRequestedImplCopyWith(
    _$AuthUserRefreshRequestedImpl value,
    $Res Function(_$AuthUserRefreshRequestedImpl) then,
  ) = __$$AuthUserRefreshRequestedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AuthUserRefreshRequestedImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$AuthUserRefreshRequestedImpl>
    implements _$$AuthUserRefreshRequestedImplCopyWith<$Res> {
  __$$AuthUserRefreshRequestedImplCopyWithImpl(
    _$AuthUserRefreshRequestedImpl _value,
    $Res Function(_$AuthUserRefreshRequestedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$AuthUserRefreshRequestedImpl implements AuthUserRefreshRequested {
  const _$AuthUserRefreshRequestedImpl();

  @override
  String toString() {
    return 'AuthEvent.userRefreshRequested()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthUserRefreshRequestedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkRequested,
    required TResult Function(UserLogin userLogin) loginRequested,
    required TResult Function(UserCreate userCreate) signUpRequested,
    required TResult Function() logoutRequested,
    required TResult Function() userRefreshRequested,
    required TResult Function() tokenRefreshRequested,
  }) {
    return userRefreshRequested();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkRequested,
    TResult? Function(UserLogin userLogin)? loginRequested,
    TResult? Function(UserCreate userCreate)? signUpRequested,
    TResult? Function()? logoutRequested,
    TResult? Function()? userRefreshRequested,
    TResult? Function()? tokenRefreshRequested,
  }) {
    return userRefreshRequested?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkRequested,
    TResult Function(UserLogin userLogin)? loginRequested,
    TResult Function(UserCreate userCreate)? signUpRequested,
    TResult Function()? logoutRequested,
    TResult Function()? userRefreshRequested,
    TResult Function()? tokenRefreshRequested,
    required TResult orElse(),
  }) {
    if (userRefreshRequested != null) {
      return userRefreshRequested();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthCheckRequested value) checkRequested,
    required TResult Function(AuthLoginRequested value) loginRequested,
    required TResult Function(AuthSignUpRequested value) signUpRequested,
    required TResult Function(AuthLogoutRequested value) logoutRequested,
    required TResult Function(AuthUserRefreshRequested value)
    userRefreshRequested,
    required TResult Function(AuthTokenRefreshRequested value)
    tokenRefreshRequested,
  }) {
    return userRefreshRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthCheckRequested value)? checkRequested,
    TResult? Function(AuthLoginRequested value)? loginRequested,
    TResult? Function(AuthSignUpRequested value)? signUpRequested,
    TResult? Function(AuthLogoutRequested value)? logoutRequested,
    TResult? Function(AuthUserRefreshRequested value)? userRefreshRequested,
    TResult? Function(AuthTokenRefreshRequested value)? tokenRefreshRequested,
  }) {
    return userRefreshRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthCheckRequested value)? checkRequested,
    TResult Function(AuthLoginRequested value)? loginRequested,
    TResult Function(AuthSignUpRequested value)? signUpRequested,
    TResult Function(AuthLogoutRequested value)? logoutRequested,
    TResult Function(AuthUserRefreshRequested value)? userRefreshRequested,
    TResult Function(AuthTokenRefreshRequested value)? tokenRefreshRequested,
    required TResult orElse(),
  }) {
    if (userRefreshRequested != null) {
      return userRefreshRequested(this);
    }
    return orElse();
  }
}

abstract class AuthUserRefreshRequested implements AuthEvent {
  const factory AuthUserRefreshRequested() = _$AuthUserRefreshRequestedImpl;
}

/// @nodoc
abstract class _$$AuthTokenRefreshRequestedImplCopyWith<$Res> {
  factory _$$AuthTokenRefreshRequestedImplCopyWith(
    _$AuthTokenRefreshRequestedImpl value,
    $Res Function(_$AuthTokenRefreshRequestedImpl) then,
  ) = __$$AuthTokenRefreshRequestedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AuthTokenRefreshRequestedImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$AuthTokenRefreshRequestedImpl>
    implements _$$AuthTokenRefreshRequestedImplCopyWith<$Res> {
  __$$AuthTokenRefreshRequestedImplCopyWithImpl(
    _$AuthTokenRefreshRequestedImpl _value,
    $Res Function(_$AuthTokenRefreshRequestedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$AuthTokenRefreshRequestedImpl implements AuthTokenRefreshRequested {
  const _$AuthTokenRefreshRequestedImpl();

  @override
  String toString() {
    return 'AuthEvent.tokenRefreshRequested()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthTokenRefreshRequestedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkRequested,
    required TResult Function(UserLogin userLogin) loginRequested,
    required TResult Function(UserCreate userCreate) signUpRequested,
    required TResult Function() logoutRequested,
    required TResult Function() userRefreshRequested,
    required TResult Function() tokenRefreshRequested,
  }) {
    return tokenRefreshRequested();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkRequested,
    TResult? Function(UserLogin userLogin)? loginRequested,
    TResult? Function(UserCreate userCreate)? signUpRequested,
    TResult? Function()? logoutRequested,
    TResult? Function()? userRefreshRequested,
    TResult? Function()? tokenRefreshRequested,
  }) {
    return tokenRefreshRequested?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkRequested,
    TResult Function(UserLogin userLogin)? loginRequested,
    TResult Function(UserCreate userCreate)? signUpRequested,
    TResult Function()? logoutRequested,
    TResult Function()? userRefreshRequested,
    TResult Function()? tokenRefreshRequested,
    required TResult orElse(),
  }) {
    if (tokenRefreshRequested != null) {
      return tokenRefreshRequested();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthCheckRequested value) checkRequested,
    required TResult Function(AuthLoginRequested value) loginRequested,
    required TResult Function(AuthSignUpRequested value) signUpRequested,
    required TResult Function(AuthLogoutRequested value) logoutRequested,
    required TResult Function(AuthUserRefreshRequested value)
    userRefreshRequested,
    required TResult Function(AuthTokenRefreshRequested value)
    tokenRefreshRequested,
  }) {
    return tokenRefreshRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthCheckRequested value)? checkRequested,
    TResult? Function(AuthLoginRequested value)? loginRequested,
    TResult? Function(AuthSignUpRequested value)? signUpRequested,
    TResult? Function(AuthLogoutRequested value)? logoutRequested,
    TResult? Function(AuthUserRefreshRequested value)? userRefreshRequested,
    TResult? Function(AuthTokenRefreshRequested value)? tokenRefreshRequested,
  }) {
    return tokenRefreshRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthCheckRequested value)? checkRequested,
    TResult Function(AuthLoginRequested value)? loginRequested,
    TResult Function(AuthSignUpRequested value)? signUpRequested,
    TResult Function(AuthLogoutRequested value)? logoutRequested,
    TResult Function(AuthUserRefreshRequested value)? userRefreshRequested,
    TResult Function(AuthTokenRefreshRequested value)? tokenRefreshRequested,
    required TResult orElse(),
  }) {
    if (tokenRefreshRequested != null) {
      return tokenRefreshRequested(this);
    }
    return orElse();
  }
}

abstract class AuthTokenRefreshRequested implements AuthEvent {
  const factory AuthTokenRefreshRequested() = _$AuthTokenRefreshRequestedImpl;
}
