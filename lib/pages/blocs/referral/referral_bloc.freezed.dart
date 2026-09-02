// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'referral_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$ReferralEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function() refresh,
    required TResult Function(String code) checkCode,
    required TResult Function() resetCodeCheck,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function()? refresh,
    TResult? Function(String code)? checkCode,
    TResult? Function()? resetCodeCheck,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function()? refresh,
    TResult Function(String code)? checkCode,
    TResult Function()? resetCodeCheck,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Load value) load,
    required TResult Function(_Refresh value) refresh,
    required TResult Function(_CheckCode value) checkCode,
    required TResult Function(_ResetCodeCheck value) resetCodeCheck,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Load value)? load,
    TResult? Function(_Refresh value)? refresh,
    TResult? Function(_CheckCode value)? checkCode,
    TResult? Function(_ResetCodeCheck value)? resetCodeCheck,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Load value)? load,
    TResult Function(_Refresh value)? refresh,
    TResult Function(_CheckCode value)? checkCode,
    TResult Function(_ResetCodeCheck value)? resetCodeCheck,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReferralEventCopyWith<$Res> {
  factory $ReferralEventCopyWith(
    ReferralEvent value,
    $Res Function(ReferralEvent) then,
  ) = _$ReferralEventCopyWithImpl<$Res, ReferralEvent>;
}

/// @nodoc
class _$ReferralEventCopyWithImpl<$Res, $Val extends ReferralEvent>
    implements $ReferralEventCopyWith<$Res> {
  _$ReferralEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReferralEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$LoadImplCopyWith<$Res> {
  factory _$$LoadImplCopyWith(
    _$LoadImpl value,
    $Res Function(_$LoadImpl) then,
  ) = __$$LoadImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadImplCopyWithImpl<$Res>
    extends _$ReferralEventCopyWithImpl<$Res, _$LoadImpl>
    implements _$$LoadImplCopyWith<$Res> {
  __$$LoadImplCopyWithImpl(_$LoadImpl _value, $Res Function(_$LoadImpl) _then)
    : super(_value, _then);

  /// Create a copy of ReferralEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadImpl implements _Load {
  const _$LoadImpl();

  @override
  String toString() {
    return 'ReferralEvent.load()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function() refresh,
    required TResult Function(String code) checkCode,
    required TResult Function() resetCodeCheck,
  }) {
    return load();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function()? refresh,
    TResult? Function(String code)? checkCode,
    TResult? Function()? resetCodeCheck,
  }) {
    return load?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function()? refresh,
    TResult Function(String code)? checkCode,
    TResult Function()? resetCodeCheck,
    required TResult orElse(),
  }) {
    if (load != null) {
      return load();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Load value) load,
    required TResult Function(_Refresh value) refresh,
    required TResult Function(_CheckCode value) checkCode,
    required TResult Function(_ResetCodeCheck value) resetCodeCheck,
  }) {
    return load(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Load value)? load,
    TResult? Function(_Refresh value)? refresh,
    TResult? Function(_CheckCode value)? checkCode,
    TResult? Function(_ResetCodeCheck value)? resetCodeCheck,
  }) {
    return load?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Load value)? load,
    TResult Function(_Refresh value)? refresh,
    TResult Function(_CheckCode value)? checkCode,
    TResult Function(_ResetCodeCheck value)? resetCodeCheck,
    required TResult orElse(),
  }) {
    if (load != null) {
      return load(this);
    }
    return orElse();
  }
}

abstract class _Load implements ReferralEvent {
  const factory _Load() = _$LoadImpl;
}

/// @nodoc
abstract class _$$RefreshImplCopyWith<$Res> {
  factory _$$RefreshImplCopyWith(
    _$RefreshImpl value,
    $Res Function(_$RefreshImpl) then,
  ) = __$$RefreshImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$RefreshImplCopyWithImpl<$Res>
    extends _$ReferralEventCopyWithImpl<$Res, _$RefreshImpl>
    implements _$$RefreshImplCopyWith<$Res> {
  __$$RefreshImplCopyWithImpl(
    _$RefreshImpl _value,
    $Res Function(_$RefreshImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReferralEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$RefreshImpl implements _Refresh {
  const _$RefreshImpl();

  @override
  String toString() {
    return 'ReferralEvent.refresh()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$RefreshImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function() refresh,
    required TResult Function(String code) checkCode,
    required TResult Function() resetCodeCheck,
  }) {
    return refresh();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function()? refresh,
    TResult? Function(String code)? checkCode,
    TResult? Function()? resetCodeCheck,
  }) {
    return refresh?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function()? refresh,
    TResult Function(String code)? checkCode,
    TResult Function()? resetCodeCheck,
    required TResult orElse(),
  }) {
    if (refresh != null) {
      return refresh();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Load value) load,
    required TResult Function(_Refresh value) refresh,
    required TResult Function(_CheckCode value) checkCode,
    required TResult Function(_ResetCodeCheck value) resetCodeCheck,
  }) {
    return refresh(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Load value)? load,
    TResult? Function(_Refresh value)? refresh,
    TResult? Function(_CheckCode value)? checkCode,
    TResult? Function(_ResetCodeCheck value)? resetCodeCheck,
  }) {
    return refresh?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Load value)? load,
    TResult Function(_Refresh value)? refresh,
    TResult Function(_CheckCode value)? checkCode,
    TResult Function(_ResetCodeCheck value)? resetCodeCheck,
    required TResult orElse(),
  }) {
    if (refresh != null) {
      return refresh(this);
    }
    return orElse();
  }
}

abstract class _Refresh implements ReferralEvent {
  const factory _Refresh() = _$RefreshImpl;
}

/// @nodoc
abstract class _$$CheckCodeImplCopyWith<$Res> {
  factory _$$CheckCodeImplCopyWith(
    _$CheckCodeImpl value,
    $Res Function(_$CheckCodeImpl) then,
  ) = __$$CheckCodeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String code});
}

/// @nodoc
class __$$CheckCodeImplCopyWithImpl<$Res>
    extends _$ReferralEventCopyWithImpl<$Res, _$CheckCodeImpl>
    implements _$$CheckCodeImplCopyWith<$Res> {
  __$$CheckCodeImplCopyWithImpl(
    _$CheckCodeImpl _value,
    $Res Function(_$CheckCodeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReferralEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? code = null}) {
    return _then(
      _$CheckCodeImpl(
        null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$CheckCodeImpl implements _CheckCode {
  const _$CheckCodeImpl(this.code);

  @override
  final String code;

  @override
  String toString() {
    return 'ReferralEvent.checkCode(code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CheckCodeImpl &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, code);

  /// Create a copy of ReferralEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CheckCodeImplCopyWith<_$CheckCodeImpl> get copyWith =>
      __$$CheckCodeImplCopyWithImpl<_$CheckCodeImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function() refresh,
    required TResult Function(String code) checkCode,
    required TResult Function() resetCodeCheck,
  }) {
    return checkCode(code);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function()? refresh,
    TResult? Function(String code)? checkCode,
    TResult? Function()? resetCodeCheck,
  }) {
    return checkCode?.call(code);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function()? refresh,
    TResult Function(String code)? checkCode,
    TResult Function()? resetCodeCheck,
    required TResult orElse(),
  }) {
    if (checkCode != null) {
      return checkCode(code);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Load value) load,
    required TResult Function(_Refresh value) refresh,
    required TResult Function(_CheckCode value) checkCode,
    required TResult Function(_ResetCodeCheck value) resetCodeCheck,
  }) {
    return checkCode(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Load value)? load,
    TResult? Function(_Refresh value)? refresh,
    TResult? Function(_CheckCode value)? checkCode,
    TResult? Function(_ResetCodeCheck value)? resetCodeCheck,
  }) {
    return checkCode?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Load value)? load,
    TResult Function(_Refresh value)? refresh,
    TResult Function(_CheckCode value)? checkCode,
    TResult Function(_ResetCodeCheck value)? resetCodeCheck,
    required TResult orElse(),
  }) {
    if (checkCode != null) {
      return checkCode(this);
    }
    return orElse();
  }
}

abstract class _CheckCode implements ReferralEvent {
  const factory _CheckCode(final String code) = _$CheckCodeImpl;

  String get code;

  /// Create a copy of ReferralEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CheckCodeImplCopyWith<_$CheckCodeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ResetCodeCheckImplCopyWith<$Res> {
  factory _$$ResetCodeCheckImplCopyWith(
    _$ResetCodeCheckImpl value,
    $Res Function(_$ResetCodeCheckImpl) then,
  ) = __$$ResetCodeCheckImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ResetCodeCheckImplCopyWithImpl<$Res>
    extends _$ReferralEventCopyWithImpl<$Res, _$ResetCodeCheckImpl>
    implements _$$ResetCodeCheckImplCopyWith<$Res> {
  __$$ResetCodeCheckImplCopyWithImpl(
    _$ResetCodeCheckImpl _value,
    $Res Function(_$ResetCodeCheckImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReferralEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ResetCodeCheckImpl implements _ResetCodeCheck {
  const _$ResetCodeCheckImpl();

  @override
  String toString() {
    return 'ReferralEvent.resetCodeCheck()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ResetCodeCheckImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function() refresh,
    required TResult Function(String code) checkCode,
    required TResult Function() resetCodeCheck,
  }) {
    return resetCodeCheck();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function()? refresh,
    TResult? Function(String code)? checkCode,
    TResult? Function()? resetCodeCheck,
  }) {
    return resetCodeCheck?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function()? refresh,
    TResult Function(String code)? checkCode,
    TResult Function()? resetCodeCheck,
    required TResult orElse(),
  }) {
    if (resetCodeCheck != null) {
      return resetCodeCheck();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Load value) load,
    required TResult Function(_Refresh value) refresh,
    required TResult Function(_CheckCode value) checkCode,
    required TResult Function(_ResetCodeCheck value) resetCodeCheck,
  }) {
    return resetCodeCheck(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Load value)? load,
    TResult? Function(_Refresh value)? refresh,
    TResult? Function(_CheckCode value)? checkCode,
    TResult? Function(_ResetCodeCheck value)? resetCodeCheck,
  }) {
    return resetCodeCheck?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Load value)? load,
    TResult Function(_Refresh value)? refresh,
    TResult Function(_CheckCode value)? checkCode,
    TResult Function(_ResetCodeCheck value)? resetCodeCheck,
    required TResult orElse(),
  }) {
    if (resetCodeCheck != null) {
      return resetCodeCheck(this);
    }
    return orElse();
  }
}

abstract class _ResetCodeCheck implements ReferralEvent {
  const factory _ResetCodeCheck() = _$ResetCodeCheckImpl;
}

/// @nodoc
mixin _$ReferralState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      MyReferralCode myCode,
      ReferralStats stats,
      List<ReferralReward> availableRewards,
    )
    loaded,
    required TResult Function(String message) error,
    required TResult Function() codeChecking,
    required TResult Function(ReferralCodeCheck result) codeChecked,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      MyReferralCode myCode,
      ReferralStats stats,
      List<ReferralReward> availableRewards,
    )?
    loaded,
    TResult? Function(String message)? error,
    TResult? Function()? codeChecking,
    TResult? Function(ReferralCodeCheck result)? codeChecked,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      MyReferralCode myCode,
      ReferralStats stats,
      List<ReferralReward> availableRewards,
    )?
    loaded,
    TResult Function(String message)? error,
    TResult Function()? codeChecking,
    TResult Function(ReferralCodeCheck result)? codeChecked,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(ReferralLoaded value) loaded,
    required TResult Function(_Error value) error,
    required TResult Function(_CodeChecking value) codeChecking,
    required TResult Function(_CodeChecked value) codeChecked,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(ReferralLoaded value)? loaded,
    TResult? Function(_Error value)? error,
    TResult? Function(_CodeChecking value)? codeChecking,
    TResult? Function(_CodeChecked value)? codeChecked,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(ReferralLoaded value)? loaded,
    TResult Function(_Error value)? error,
    TResult Function(_CodeChecking value)? codeChecking,
    TResult Function(_CodeChecked value)? codeChecked,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReferralStateCopyWith<$Res> {
  factory $ReferralStateCopyWith(
    ReferralState value,
    $Res Function(ReferralState) then,
  ) = _$ReferralStateCopyWithImpl<$Res, ReferralState>;
}

/// @nodoc
class _$ReferralStateCopyWithImpl<$Res, $Val extends ReferralState>
    implements $ReferralStateCopyWith<$Res> {
  _$ReferralStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReferralState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InitialImplCopyWith<$Res> {
  factory _$$InitialImplCopyWith(
    _$InitialImpl value,
    $Res Function(_$InitialImpl) then,
  ) = __$$InitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$InitialImplCopyWithImpl<$Res>
    extends _$ReferralStateCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
    _$InitialImpl _value,
    $Res Function(_$InitialImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReferralState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitialImpl implements _Initial {
  const _$InitialImpl();

  @override
  String toString() {
    return 'ReferralState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$InitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      MyReferralCode myCode,
      ReferralStats stats,
      List<ReferralReward> availableRewards,
    )
    loaded,
    required TResult Function(String message) error,
    required TResult Function() codeChecking,
    required TResult Function(ReferralCodeCheck result) codeChecked,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      MyReferralCode myCode,
      ReferralStats stats,
      List<ReferralReward> availableRewards,
    )?
    loaded,
    TResult? Function(String message)? error,
    TResult? Function()? codeChecking,
    TResult? Function(ReferralCodeCheck result)? codeChecked,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      MyReferralCode myCode,
      ReferralStats stats,
      List<ReferralReward> availableRewards,
    )?
    loaded,
    TResult Function(String message)? error,
    TResult Function()? codeChecking,
    TResult Function(ReferralCodeCheck result)? codeChecked,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(ReferralLoaded value) loaded,
    required TResult Function(_Error value) error,
    required TResult Function(_CodeChecking value) codeChecking,
    required TResult Function(_CodeChecked value) codeChecked,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(ReferralLoaded value)? loaded,
    TResult? Function(_Error value)? error,
    TResult? Function(_CodeChecking value)? codeChecking,
    TResult? Function(_CodeChecked value)? codeChecked,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(ReferralLoaded value)? loaded,
    TResult Function(_Error value)? error,
    TResult Function(_CodeChecking value)? codeChecking,
    TResult Function(_CodeChecked value)? codeChecked,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _Initial implements ReferralState {
  const factory _Initial() = _$InitialImpl;
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
    _$LoadingImpl value,
    $Res Function(_$LoadingImpl) then,
  ) = __$$LoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$ReferralStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
    _$LoadingImpl _value,
    $Res Function(_$LoadingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReferralState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl();

  @override
  String toString() {
    return 'ReferralState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      MyReferralCode myCode,
      ReferralStats stats,
      List<ReferralReward> availableRewards,
    )
    loaded,
    required TResult Function(String message) error,
    required TResult Function() codeChecking,
    required TResult Function(ReferralCodeCheck result) codeChecked,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      MyReferralCode myCode,
      ReferralStats stats,
      List<ReferralReward> availableRewards,
    )?
    loaded,
    TResult? Function(String message)? error,
    TResult? Function()? codeChecking,
    TResult? Function(ReferralCodeCheck result)? codeChecked,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      MyReferralCode myCode,
      ReferralStats stats,
      List<ReferralReward> availableRewards,
    )?
    loaded,
    TResult Function(String message)? error,
    TResult Function()? codeChecking,
    TResult Function(ReferralCodeCheck result)? codeChecked,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(ReferralLoaded value) loaded,
    required TResult Function(_Error value) error,
    required TResult Function(_CodeChecking value) codeChecking,
    required TResult Function(_CodeChecked value) codeChecked,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(ReferralLoaded value)? loaded,
    TResult? Function(_Error value)? error,
    TResult? Function(_CodeChecking value)? codeChecking,
    TResult? Function(_CodeChecked value)? codeChecked,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(ReferralLoaded value)? loaded,
    TResult Function(_Error value)? error,
    TResult Function(_CodeChecking value)? codeChecking,
    TResult Function(_CodeChecked value)? codeChecked,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class _Loading implements ReferralState {
  const factory _Loading() = _$LoadingImpl;
}

/// @nodoc
abstract class _$$ReferralLoadedImplCopyWith<$Res> {
  factory _$$ReferralLoadedImplCopyWith(
    _$ReferralLoadedImpl value,
    $Res Function(_$ReferralLoadedImpl) then,
  ) = __$$ReferralLoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({
    MyReferralCode myCode,
    ReferralStats stats,
    List<ReferralReward> availableRewards,
  });

  $MyReferralCodeCopyWith<$Res> get myCode;
  $ReferralStatsCopyWith<$Res> get stats;
}

/// @nodoc
class __$$ReferralLoadedImplCopyWithImpl<$Res>
    extends _$ReferralStateCopyWithImpl<$Res, _$ReferralLoadedImpl>
    implements _$$ReferralLoadedImplCopyWith<$Res> {
  __$$ReferralLoadedImplCopyWithImpl(
    _$ReferralLoadedImpl _value,
    $Res Function(_$ReferralLoadedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReferralState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? myCode = null,
    Object? stats = null,
    Object? availableRewards = null,
  }) {
    return _then(
      _$ReferralLoadedImpl(
        myCode: null == myCode
            ? _value.myCode
            : myCode // ignore: cast_nullable_to_non_nullable
                  as MyReferralCode,
        stats: null == stats
            ? _value.stats
            : stats // ignore: cast_nullable_to_non_nullable
                  as ReferralStats,
        availableRewards: null == availableRewards
            ? _value._availableRewards
            : availableRewards // ignore: cast_nullable_to_non_nullable
                  as List<ReferralReward>,
      ),
    );
  }

  /// Create a copy of ReferralState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MyReferralCodeCopyWith<$Res> get myCode {
    return $MyReferralCodeCopyWith<$Res>(_value.myCode, (value) {
      return _then(_value.copyWith(myCode: value));
    });
  }

  /// Create a copy of ReferralState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReferralStatsCopyWith<$Res> get stats {
    return $ReferralStatsCopyWith<$Res>(_value.stats, (value) {
      return _then(_value.copyWith(stats: value));
    });
  }
}

/// @nodoc

class _$ReferralLoadedImpl implements ReferralLoaded {
  const _$ReferralLoadedImpl({
    required this.myCode,
    required this.stats,
    required final List<ReferralReward> availableRewards,
  }) : _availableRewards = availableRewards;

  @override
  final MyReferralCode myCode;
  @override
  final ReferralStats stats;
  final List<ReferralReward> _availableRewards;
  @override
  List<ReferralReward> get availableRewards {
    if (_availableRewards is EqualUnmodifiableListView)
      return _availableRewards;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_availableRewards);
  }

  @override
  String toString() {
    return 'ReferralState.loaded(myCode: $myCode, stats: $stats, availableRewards: $availableRewards)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReferralLoadedImpl &&
            (identical(other.myCode, myCode) || other.myCode == myCode) &&
            (identical(other.stats, stats) || other.stats == stats) &&
            const DeepCollectionEquality().equals(
              other._availableRewards,
              _availableRewards,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    myCode,
    stats,
    const DeepCollectionEquality().hash(_availableRewards),
  );

  /// Create a copy of ReferralState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReferralLoadedImplCopyWith<_$ReferralLoadedImpl> get copyWith =>
      __$$ReferralLoadedImplCopyWithImpl<_$ReferralLoadedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      MyReferralCode myCode,
      ReferralStats stats,
      List<ReferralReward> availableRewards,
    )
    loaded,
    required TResult Function(String message) error,
    required TResult Function() codeChecking,
    required TResult Function(ReferralCodeCheck result) codeChecked,
  }) {
    return loaded(myCode, stats, availableRewards);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      MyReferralCode myCode,
      ReferralStats stats,
      List<ReferralReward> availableRewards,
    )?
    loaded,
    TResult? Function(String message)? error,
    TResult? Function()? codeChecking,
    TResult? Function(ReferralCodeCheck result)? codeChecked,
  }) {
    return loaded?.call(myCode, stats, availableRewards);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      MyReferralCode myCode,
      ReferralStats stats,
      List<ReferralReward> availableRewards,
    )?
    loaded,
    TResult Function(String message)? error,
    TResult Function()? codeChecking,
    TResult Function(ReferralCodeCheck result)? codeChecked,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(myCode, stats, availableRewards);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(ReferralLoaded value) loaded,
    required TResult Function(_Error value) error,
    required TResult Function(_CodeChecking value) codeChecking,
    required TResult Function(_CodeChecked value) codeChecked,
  }) {
    return loaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(ReferralLoaded value)? loaded,
    TResult? Function(_Error value)? error,
    TResult? Function(_CodeChecking value)? codeChecking,
    TResult? Function(_CodeChecked value)? codeChecked,
  }) {
    return loaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(ReferralLoaded value)? loaded,
    TResult Function(_Error value)? error,
    TResult Function(_CodeChecking value)? codeChecking,
    TResult Function(_CodeChecked value)? codeChecked,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(this);
    }
    return orElse();
  }
}

abstract class ReferralLoaded implements ReferralState {
  const factory ReferralLoaded({
    required final MyReferralCode myCode,
    required final ReferralStats stats,
    required final List<ReferralReward> availableRewards,
  }) = _$ReferralLoadedImpl;

  MyReferralCode get myCode;
  ReferralStats get stats;
  List<ReferralReward> get availableRewards;

  /// Create a copy of ReferralState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReferralLoadedImplCopyWith<_$ReferralLoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ErrorImplCopyWith<$Res> {
  factory _$$ErrorImplCopyWith(
    _$ErrorImpl value,
    $Res Function(_$ErrorImpl) then,
  ) = __$$ErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$ErrorImplCopyWithImpl<$Res>
    extends _$ReferralStateCopyWithImpl<$Res, _$ErrorImpl>
    implements _$$ErrorImplCopyWith<$Res> {
  __$$ErrorImplCopyWithImpl(
    _$ErrorImpl _value,
    $Res Function(_$ErrorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReferralState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null}) {
    return _then(
      _$ErrorImpl(
        null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$ErrorImpl implements _Error {
  const _$ErrorImpl(this.message);

  @override
  final String message;

  @override
  String toString() {
    return 'ReferralState.error(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of ReferralState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      __$$ErrorImplCopyWithImpl<_$ErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      MyReferralCode myCode,
      ReferralStats stats,
      List<ReferralReward> availableRewards,
    )
    loaded,
    required TResult Function(String message) error,
    required TResult Function() codeChecking,
    required TResult Function(ReferralCodeCheck result) codeChecked,
  }) {
    return error(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      MyReferralCode myCode,
      ReferralStats stats,
      List<ReferralReward> availableRewards,
    )?
    loaded,
    TResult? Function(String message)? error,
    TResult? Function()? codeChecking,
    TResult? Function(ReferralCodeCheck result)? codeChecked,
  }) {
    return error?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      MyReferralCode myCode,
      ReferralStats stats,
      List<ReferralReward> availableRewards,
    )?
    loaded,
    TResult Function(String message)? error,
    TResult Function()? codeChecking,
    TResult Function(ReferralCodeCheck result)? codeChecked,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(ReferralLoaded value) loaded,
    required TResult Function(_Error value) error,
    required TResult Function(_CodeChecking value) codeChecking,
    required TResult Function(_CodeChecked value) codeChecked,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(ReferralLoaded value)? loaded,
    TResult? Function(_Error value)? error,
    TResult? Function(_CodeChecking value)? codeChecking,
    TResult? Function(_CodeChecked value)? codeChecked,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(ReferralLoaded value)? loaded,
    TResult Function(_Error value)? error,
    TResult Function(_CodeChecking value)? codeChecking,
    TResult Function(_CodeChecked value)? codeChecked,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class _Error implements ReferralState {
  const factory _Error(final String message) = _$ErrorImpl;

  String get message;

  /// Create a copy of ReferralState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CodeCheckingImplCopyWith<$Res> {
  factory _$$CodeCheckingImplCopyWith(
    _$CodeCheckingImpl value,
    $Res Function(_$CodeCheckingImpl) then,
  ) = __$$CodeCheckingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$CodeCheckingImplCopyWithImpl<$Res>
    extends _$ReferralStateCopyWithImpl<$Res, _$CodeCheckingImpl>
    implements _$$CodeCheckingImplCopyWith<$Res> {
  __$$CodeCheckingImplCopyWithImpl(
    _$CodeCheckingImpl _value,
    $Res Function(_$CodeCheckingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReferralState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$CodeCheckingImpl implements _CodeChecking {
  const _$CodeCheckingImpl();

  @override
  String toString() {
    return 'ReferralState.codeChecking()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$CodeCheckingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      MyReferralCode myCode,
      ReferralStats stats,
      List<ReferralReward> availableRewards,
    )
    loaded,
    required TResult Function(String message) error,
    required TResult Function() codeChecking,
    required TResult Function(ReferralCodeCheck result) codeChecked,
  }) {
    return codeChecking();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      MyReferralCode myCode,
      ReferralStats stats,
      List<ReferralReward> availableRewards,
    )?
    loaded,
    TResult? Function(String message)? error,
    TResult? Function()? codeChecking,
    TResult? Function(ReferralCodeCheck result)? codeChecked,
  }) {
    return codeChecking?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      MyReferralCode myCode,
      ReferralStats stats,
      List<ReferralReward> availableRewards,
    )?
    loaded,
    TResult Function(String message)? error,
    TResult Function()? codeChecking,
    TResult Function(ReferralCodeCheck result)? codeChecked,
    required TResult orElse(),
  }) {
    if (codeChecking != null) {
      return codeChecking();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(ReferralLoaded value) loaded,
    required TResult Function(_Error value) error,
    required TResult Function(_CodeChecking value) codeChecking,
    required TResult Function(_CodeChecked value) codeChecked,
  }) {
    return codeChecking(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(ReferralLoaded value)? loaded,
    TResult? Function(_Error value)? error,
    TResult? Function(_CodeChecking value)? codeChecking,
    TResult? Function(_CodeChecked value)? codeChecked,
  }) {
    return codeChecking?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(ReferralLoaded value)? loaded,
    TResult Function(_Error value)? error,
    TResult Function(_CodeChecking value)? codeChecking,
    TResult Function(_CodeChecked value)? codeChecked,
    required TResult orElse(),
  }) {
    if (codeChecking != null) {
      return codeChecking(this);
    }
    return orElse();
  }
}

abstract class _CodeChecking implements ReferralState {
  const factory _CodeChecking() = _$CodeCheckingImpl;
}

/// @nodoc
abstract class _$$CodeCheckedImplCopyWith<$Res> {
  factory _$$CodeCheckedImplCopyWith(
    _$CodeCheckedImpl value,
    $Res Function(_$CodeCheckedImpl) then,
  ) = __$$CodeCheckedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({ReferralCodeCheck result});

  $ReferralCodeCheckCopyWith<$Res> get result;
}

/// @nodoc
class __$$CodeCheckedImplCopyWithImpl<$Res>
    extends _$ReferralStateCopyWithImpl<$Res, _$CodeCheckedImpl>
    implements _$$CodeCheckedImplCopyWith<$Res> {
  __$$CodeCheckedImplCopyWithImpl(
    _$CodeCheckedImpl _value,
    $Res Function(_$CodeCheckedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReferralState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? result = null}) {
    return _then(
      _$CodeCheckedImpl(
        null == result
            ? _value.result
            : result // ignore: cast_nullable_to_non_nullable
                  as ReferralCodeCheck,
      ),
    );
  }

  /// Create a copy of ReferralState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReferralCodeCheckCopyWith<$Res> get result {
    return $ReferralCodeCheckCopyWith<$Res>(_value.result, (value) {
      return _then(_value.copyWith(result: value));
    });
  }
}

/// @nodoc

class _$CodeCheckedImpl implements _CodeChecked {
  const _$CodeCheckedImpl(this.result);

  @override
  final ReferralCodeCheck result;

  @override
  String toString() {
    return 'ReferralState.codeChecked(result: $result)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CodeCheckedImpl &&
            (identical(other.result, result) || other.result == result));
  }

  @override
  int get hashCode => Object.hash(runtimeType, result);

  /// Create a copy of ReferralState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CodeCheckedImplCopyWith<_$CodeCheckedImpl> get copyWith =>
      __$$CodeCheckedImplCopyWithImpl<_$CodeCheckedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      MyReferralCode myCode,
      ReferralStats stats,
      List<ReferralReward> availableRewards,
    )
    loaded,
    required TResult Function(String message) error,
    required TResult Function() codeChecking,
    required TResult Function(ReferralCodeCheck result) codeChecked,
  }) {
    return codeChecked(result);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      MyReferralCode myCode,
      ReferralStats stats,
      List<ReferralReward> availableRewards,
    )?
    loaded,
    TResult? Function(String message)? error,
    TResult? Function()? codeChecking,
    TResult? Function(ReferralCodeCheck result)? codeChecked,
  }) {
    return codeChecked?.call(result);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      MyReferralCode myCode,
      ReferralStats stats,
      List<ReferralReward> availableRewards,
    )?
    loaded,
    TResult Function(String message)? error,
    TResult Function()? codeChecking,
    TResult Function(ReferralCodeCheck result)? codeChecked,
    required TResult orElse(),
  }) {
    if (codeChecked != null) {
      return codeChecked(result);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(ReferralLoaded value) loaded,
    required TResult Function(_Error value) error,
    required TResult Function(_CodeChecking value) codeChecking,
    required TResult Function(_CodeChecked value) codeChecked,
  }) {
    return codeChecked(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(ReferralLoaded value)? loaded,
    TResult? Function(_Error value)? error,
    TResult? Function(_CodeChecking value)? codeChecking,
    TResult? Function(_CodeChecked value)? codeChecked,
  }) {
    return codeChecked?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(ReferralLoaded value)? loaded,
    TResult Function(_Error value)? error,
    TResult Function(_CodeChecking value)? codeChecking,
    TResult Function(_CodeChecked value)? codeChecked,
    required TResult orElse(),
  }) {
    if (codeChecked != null) {
      return codeChecked(this);
    }
    return orElse();
  }
}

abstract class _CodeChecked implements ReferralState {
  const factory _CodeChecked(final ReferralCodeCheck result) =
      _$CodeCheckedImpl;

  ReferralCodeCheck get result;

  /// Create a copy of ReferralState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CodeCheckedImplCopyWith<_$CodeCheckedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
