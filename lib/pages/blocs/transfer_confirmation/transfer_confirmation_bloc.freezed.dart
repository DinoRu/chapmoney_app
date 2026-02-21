// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transfer_confirmation_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$TransferConfirmationEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int durationMinutes) startTimer,
    required TResult Function() tick,
    required TResult Function(TransferPreviewResponse preview) confirmDeposit,
    required TResult Function() cancel,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int durationMinutes)? startTimer,
    TResult? Function()? tick,
    TResult? Function(TransferPreviewResponse preview)? confirmDeposit,
    TResult? Function()? cancel,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int durationMinutes)? startTimer,
    TResult Function()? tick,
    TResult Function(TransferPreviewResponse preview)? confirmDeposit,
    TResult Function()? cancel,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_StartTimer value) startTimer,
    required TResult Function(_Tick value) tick,
    required TResult Function(_ConfirmDeposit value) confirmDeposit,
    required TResult Function(_Cancel value) cancel,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_StartTimer value)? startTimer,
    TResult? Function(_Tick value)? tick,
    TResult? Function(_ConfirmDeposit value)? confirmDeposit,
    TResult? Function(_Cancel value)? cancel,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_StartTimer value)? startTimer,
    TResult Function(_Tick value)? tick,
    TResult Function(_ConfirmDeposit value)? confirmDeposit,
    TResult Function(_Cancel value)? cancel,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransferConfirmationEventCopyWith<$Res> {
  factory $TransferConfirmationEventCopyWith(
    TransferConfirmationEvent value,
    $Res Function(TransferConfirmationEvent) then,
  ) = _$TransferConfirmationEventCopyWithImpl<$Res, TransferConfirmationEvent>;
}

/// @nodoc
class _$TransferConfirmationEventCopyWithImpl<
  $Res,
  $Val extends TransferConfirmationEvent
>
    implements $TransferConfirmationEventCopyWith<$Res> {
  _$TransferConfirmationEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransferConfirmationEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$StartTimerImplCopyWith<$Res> {
  factory _$$StartTimerImplCopyWith(
    _$StartTimerImpl value,
    $Res Function(_$StartTimerImpl) then,
  ) = __$$StartTimerImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int durationMinutes});
}

/// @nodoc
class __$$StartTimerImplCopyWithImpl<$Res>
    extends _$TransferConfirmationEventCopyWithImpl<$Res, _$StartTimerImpl>
    implements _$$StartTimerImplCopyWith<$Res> {
  __$$StartTimerImplCopyWithImpl(
    _$StartTimerImpl _value,
    $Res Function(_$StartTimerImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferConfirmationEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? durationMinutes = null}) {
    return _then(
      _$StartTimerImpl(
        durationMinutes: null == durationMinutes
            ? _value.durationMinutes
            : durationMinutes // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$StartTimerImpl with DiagnosticableTreeMixin implements _StartTimer {
  const _$StartTimerImpl({this.durationMinutes = 15});

  @override
  @JsonKey()
  final int durationMinutes;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferConfirmationEvent.startTimer(durationMinutes: $durationMinutes)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TransferConfirmationEvent.startTimer'))
      ..add(DiagnosticsProperty('durationMinutes', durationMinutes));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StartTimerImpl &&
            (identical(other.durationMinutes, durationMinutes) ||
                other.durationMinutes == durationMinutes));
  }

  @override
  int get hashCode => Object.hash(runtimeType, durationMinutes);

  /// Create a copy of TransferConfirmationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StartTimerImplCopyWith<_$StartTimerImpl> get copyWith =>
      __$$StartTimerImplCopyWithImpl<_$StartTimerImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int durationMinutes) startTimer,
    required TResult Function() tick,
    required TResult Function(TransferPreviewResponse preview) confirmDeposit,
    required TResult Function() cancel,
  }) {
    return startTimer(durationMinutes);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int durationMinutes)? startTimer,
    TResult? Function()? tick,
    TResult? Function(TransferPreviewResponse preview)? confirmDeposit,
    TResult? Function()? cancel,
  }) {
    return startTimer?.call(durationMinutes);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int durationMinutes)? startTimer,
    TResult Function()? tick,
    TResult Function(TransferPreviewResponse preview)? confirmDeposit,
    TResult Function()? cancel,
    required TResult orElse(),
  }) {
    if (startTimer != null) {
      return startTimer(durationMinutes);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_StartTimer value) startTimer,
    required TResult Function(_Tick value) tick,
    required TResult Function(_ConfirmDeposit value) confirmDeposit,
    required TResult Function(_Cancel value) cancel,
  }) {
    return startTimer(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_StartTimer value)? startTimer,
    TResult? Function(_Tick value)? tick,
    TResult? Function(_ConfirmDeposit value)? confirmDeposit,
    TResult? Function(_Cancel value)? cancel,
  }) {
    return startTimer?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_StartTimer value)? startTimer,
    TResult Function(_Tick value)? tick,
    TResult Function(_ConfirmDeposit value)? confirmDeposit,
    TResult Function(_Cancel value)? cancel,
    required TResult orElse(),
  }) {
    if (startTimer != null) {
      return startTimer(this);
    }
    return orElse();
  }
}

abstract class _StartTimer implements TransferConfirmationEvent {
  const factory _StartTimer({final int durationMinutes}) = _$StartTimerImpl;

  int get durationMinutes;

  /// Create a copy of TransferConfirmationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StartTimerImplCopyWith<_$StartTimerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TickImplCopyWith<$Res> {
  factory _$$TickImplCopyWith(
    _$TickImpl value,
    $Res Function(_$TickImpl) then,
  ) = __$$TickImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$TickImplCopyWithImpl<$Res>
    extends _$TransferConfirmationEventCopyWithImpl<$Res, _$TickImpl>
    implements _$$TickImplCopyWith<$Res> {
  __$$TickImplCopyWithImpl(_$TickImpl _value, $Res Function(_$TickImpl) _then)
    : super(_value, _then);

  /// Create a copy of TransferConfirmationEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$TickImpl with DiagnosticableTreeMixin implements _Tick {
  const _$TickImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferConfirmationEvent.tick()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TransferConfirmationEvent.tick'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$TickImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int durationMinutes) startTimer,
    required TResult Function() tick,
    required TResult Function(TransferPreviewResponse preview) confirmDeposit,
    required TResult Function() cancel,
  }) {
    return tick();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int durationMinutes)? startTimer,
    TResult? Function()? tick,
    TResult? Function(TransferPreviewResponse preview)? confirmDeposit,
    TResult? Function()? cancel,
  }) {
    return tick?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int durationMinutes)? startTimer,
    TResult Function()? tick,
    TResult Function(TransferPreviewResponse preview)? confirmDeposit,
    TResult Function()? cancel,
    required TResult orElse(),
  }) {
    if (tick != null) {
      return tick();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_StartTimer value) startTimer,
    required TResult Function(_Tick value) tick,
    required TResult Function(_ConfirmDeposit value) confirmDeposit,
    required TResult Function(_Cancel value) cancel,
  }) {
    return tick(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_StartTimer value)? startTimer,
    TResult? Function(_Tick value)? tick,
    TResult? Function(_ConfirmDeposit value)? confirmDeposit,
    TResult? Function(_Cancel value)? cancel,
  }) {
    return tick?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_StartTimer value)? startTimer,
    TResult Function(_Tick value)? tick,
    TResult Function(_ConfirmDeposit value)? confirmDeposit,
    TResult Function(_Cancel value)? cancel,
    required TResult orElse(),
  }) {
    if (tick != null) {
      return tick(this);
    }
    return orElse();
  }
}

abstract class _Tick implements TransferConfirmationEvent {
  const factory _Tick() = _$TickImpl;
}

/// @nodoc
abstract class _$$ConfirmDepositImplCopyWith<$Res> {
  factory _$$ConfirmDepositImplCopyWith(
    _$ConfirmDepositImpl value,
    $Res Function(_$ConfirmDepositImpl) then,
  ) = __$$ConfirmDepositImplCopyWithImpl<$Res>;
  @useResult
  $Res call({TransferPreviewResponse preview});

  $TransferPreviewResponseCopyWith<$Res> get preview;
}

/// @nodoc
class __$$ConfirmDepositImplCopyWithImpl<$Res>
    extends _$TransferConfirmationEventCopyWithImpl<$Res, _$ConfirmDepositImpl>
    implements _$$ConfirmDepositImplCopyWith<$Res> {
  __$$ConfirmDepositImplCopyWithImpl(
    _$ConfirmDepositImpl _value,
    $Res Function(_$ConfirmDepositImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferConfirmationEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? preview = null}) {
    return _then(
      _$ConfirmDepositImpl(
        preview: null == preview
            ? _value.preview
            : preview // ignore: cast_nullable_to_non_nullable
                  as TransferPreviewResponse,
      ),
    );
  }

  /// Create a copy of TransferConfirmationEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TransferPreviewResponseCopyWith<$Res> get preview {
    return $TransferPreviewResponseCopyWith<$Res>(_value.preview, (value) {
      return _then(_value.copyWith(preview: value));
    });
  }
}

/// @nodoc

class _$ConfirmDepositImpl
    with DiagnosticableTreeMixin
    implements _ConfirmDeposit {
  const _$ConfirmDepositImpl({required this.preview});

  @override
  final TransferPreviewResponse preview;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferConfirmationEvent.confirmDeposit(preview: $preview)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(
        DiagnosticsProperty('type', 'TransferConfirmationEvent.confirmDeposit'),
      )
      ..add(DiagnosticsProperty('preview', preview));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConfirmDepositImpl &&
            (identical(other.preview, preview) || other.preview == preview));
  }

  @override
  int get hashCode => Object.hash(runtimeType, preview);

  /// Create a copy of TransferConfirmationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ConfirmDepositImplCopyWith<_$ConfirmDepositImpl> get copyWith =>
      __$$ConfirmDepositImplCopyWithImpl<_$ConfirmDepositImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int durationMinutes) startTimer,
    required TResult Function() tick,
    required TResult Function(TransferPreviewResponse preview) confirmDeposit,
    required TResult Function() cancel,
  }) {
    return confirmDeposit(preview);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int durationMinutes)? startTimer,
    TResult? Function()? tick,
    TResult? Function(TransferPreviewResponse preview)? confirmDeposit,
    TResult? Function()? cancel,
  }) {
    return confirmDeposit?.call(preview);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int durationMinutes)? startTimer,
    TResult Function()? tick,
    TResult Function(TransferPreviewResponse preview)? confirmDeposit,
    TResult Function()? cancel,
    required TResult orElse(),
  }) {
    if (confirmDeposit != null) {
      return confirmDeposit(preview);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_StartTimer value) startTimer,
    required TResult Function(_Tick value) tick,
    required TResult Function(_ConfirmDeposit value) confirmDeposit,
    required TResult Function(_Cancel value) cancel,
  }) {
    return confirmDeposit(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_StartTimer value)? startTimer,
    TResult? Function(_Tick value)? tick,
    TResult? Function(_ConfirmDeposit value)? confirmDeposit,
    TResult? Function(_Cancel value)? cancel,
  }) {
    return confirmDeposit?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_StartTimer value)? startTimer,
    TResult Function(_Tick value)? tick,
    TResult Function(_ConfirmDeposit value)? confirmDeposit,
    TResult Function(_Cancel value)? cancel,
    required TResult orElse(),
  }) {
    if (confirmDeposit != null) {
      return confirmDeposit(this);
    }
    return orElse();
  }
}

abstract class _ConfirmDeposit implements TransferConfirmationEvent {
  const factory _ConfirmDeposit({
    required final TransferPreviewResponse preview,
  }) = _$ConfirmDepositImpl;

  TransferPreviewResponse get preview;

  /// Create a copy of TransferConfirmationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ConfirmDepositImplCopyWith<_$ConfirmDepositImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CancelImplCopyWith<$Res> {
  factory _$$CancelImplCopyWith(
    _$CancelImpl value,
    $Res Function(_$CancelImpl) then,
  ) = __$$CancelImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$CancelImplCopyWithImpl<$Res>
    extends _$TransferConfirmationEventCopyWithImpl<$Res, _$CancelImpl>
    implements _$$CancelImplCopyWith<$Res> {
  __$$CancelImplCopyWithImpl(
    _$CancelImpl _value,
    $Res Function(_$CancelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferConfirmationEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$CancelImpl with DiagnosticableTreeMixin implements _Cancel {
  const _$CancelImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferConfirmationEvent.cancel()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TransferConfirmationEvent.cancel'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$CancelImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int durationMinutes) startTimer,
    required TResult Function() tick,
    required TResult Function(TransferPreviewResponse preview) confirmDeposit,
    required TResult Function() cancel,
  }) {
    return cancel();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int durationMinutes)? startTimer,
    TResult? Function()? tick,
    TResult? Function(TransferPreviewResponse preview)? confirmDeposit,
    TResult? Function()? cancel,
  }) {
    return cancel?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int durationMinutes)? startTimer,
    TResult Function()? tick,
    TResult Function(TransferPreviewResponse preview)? confirmDeposit,
    TResult Function()? cancel,
    required TResult orElse(),
  }) {
    if (cancel != null) {
      return cancel();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_StartTimer value) startTimer,
    required TResult Function(_Tick value) tick,
    required TResult Function(_ConfirmDeposit value) confirmDeposit,
    required TResult Function(_Cancel value) cancel,
  }) {
    return cancel(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_StartTimer value)? startTimer,
    TResult? Function(_Tick value)? tick,
    TResult? Function(_ConfirmDeposit value)? confirmDeposit,
    TResult? Function(_Cancel value)? cancel,
  }) {
    return cancel?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_StartTimer value)? startTimer,
    TResult Function(_Tick value)? tick,
    TResult Function(_ConfirmDeposit value)? confirmDeposit,
    TResult Function(_Cancel value)? cancel,
    required TResult orElse(),
  }) {
    if (cancel != null) {
      return cancel(this);
    }
    return orElse();
  }
}

abstract class _Cancel implements TransferConfirmationEvent {
  const factory _Cancel() = _$CancelImpl;
}

/// @nodoc
mixin _$TransferConfirmationState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(int remainingSeconds) waiting,
    required TResult Function() submitting,
    required TResult Function(Transaction transaction) confirmed,
    required TResult Function() expired,
    required TResult Function() cancelled,
    required TResult Function(String message, bool canRetry) error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(int remainingSeconds)? waiting,
    TResult? Function()? submitting,
    TResult? Function(Transaction transaction)? confirmed,
    TResult? Function()? expired,
    TResult? Function()? cancelled,
    TResult? Function(String message, bool canRetry)? error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(int remainingSeconds)? waiting,
    TResult Function()? submitting,
    TResult Function(Transaction transaction)? confirmed,
    TResult Function()? expired,
    TResult Function()? cancelled,
    TResult Function(String message, bool canRetry)? error,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TransferConfirmationInitial value) initial,
    required TResult Function(TransferConfirmationWaiting value) waiting,
    required TResult Function(TransferConfirmationSubmitting value) submitting,
    required TResult Function(TransferConfirmationConfirmed value) confirmed,
    required TResult Function(TransferConfirmationExpired value) expired,
    required TResult Function(TransferConfirmationCancelled value) cancelled,
    required TResult Function(TransferConfirmationError value) error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TransferConfirmationInitial value)? initial,
    TResult? Function(TransferConfirmationWaiting value)? waiting,
    TResult? Function(TransferConfirmationSubmitting value)? submitting,
    TResult? Function(TransferConfirmationConfirmed value)? confirmed,
    TResult? Function(TransferConfirmationExpired value)? expired,
    TResult? Function(TransferConfirmationCancelled value)? cancelled,
    TResult? Function(TransferConfirmationError value)? error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TransferConfirmationInitial value)? initial,
    TResult Function(TransferConfirmationWaiting value)? waiting,
    TResult Function(TransferConfirmationSubmitting value)? submitting,
    TResult Function(TransferConfirmationConfirmed value)? confirmed,
    TResult Function(TransferConfirmationExpired value)? expired,
    TResult Function(TransferConfirmationCancelled value)? cancelled,
    TResult Function(TransferConfirmationError value)? error,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransferConfirmationStateCopyWith<$Res> {
  factory $TransferConfirmationStateCopyWith(
    TransferConfirmationState value,
    $Res Function(TransferConfirmationState) then,
  ) = _$TransferConfirmationStateCopyWithImpl<$Res, TransferConfirmationState>;
}

/// @nodoc
class _$TransferConfirmationStateCopyWithImpl<
  $Res,
  $Val extends TransferConfirmationState
>
    implements $TransferConfirmationStateCopyWith<$Res> {
  _$TransferConfirmationStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransferConfirmationState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$TransferConfirmationInitialImplCopyWith<$Res> {
  factory _$$TransferConfirmationInitialImplCopyWith(
    _$TransferConfirmationInitialImpl value,
    $Res Function(_$TransferConfirmationInitialImpl) then,
  ) = __$$TransferConfirmationInitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$TransferConfirmationInitialImplCopyWithImpl<$Res>
    extends
        _$TransferConfirmationStateCopyWithImpl<
          $Res,
          _$TransferConfirmationInitialImpl
        >
    implements _$$TransferConfirmationInitialImplCopyWith<$Res> {
  __$$TransferConfirmationInitialImplCopyWithImpl(
    _$TransferConfirmationInitialImpl _value,
    $Res Function(_$TransferConfirmationInitialImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferConfirmationState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$TransferConfirmationInitialImpl
    with DiagnosticableTreeMixin
    implements TransferConfirmationInitial {
  const _$TransferConfirmationInitialImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferConfirmationState.initial()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TransferConfirmationState.initial'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferConfirmationInitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(int remainingSeconds) waiting,
    required TResult Function() submitting,
    required TResult Function(Transaction transaction) confirmed,
    required TResult Function() expired,
    required TResult Function() cancelled,
    required TResult Function(String message, bool canRetry) error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(int remainingSeconds)? waiting,
    TResult? Function()? submitting,
    TResult? Function(Transaction transaction)? confirmed,
    TResult? Function()? expired,
    TResult? Function()? cancelled,
    TResult? Function(String message, bool canRetry)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(int remainingSeconds)? waiting,
    TResult Function()? submitting,
    TResult Function(Transaction transaction)? confirmed,
    TResult Function()? expired,
    TResult Function()? cancelled,
    TResult Function(String message, bool canRetry)? error,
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
    required TResult Function(TransferConfirmationInitial value) initial,
    required TResult Function(TransferConfirmationWaiting value) waiting,
    required TResult Function(TransferConfirmationSubmitting value) submitting,
    required TResult Function(TransferConfirmationConfirmed value) confirmed,
    required TResult Function(TransferConfirmationExpired value) expired,
    required TResult Function(TransferConfirmationCancelled value) cancelled,
    required TResult Function(TransferConfirmationError value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TransferConfirmationInitial value)? initial,
    TResult? Function(TransferConfirmationWaiting value)? waiting,
    TResult? Function(TransferConfirmationSubmitting value)? submitting,
    TResult? Function(TransferConfirmationConfirmed value)? confirmed,
    TResult? Function(TransferConfirmationExpired value)? expired,
    TResult? Function(TransferConfirmationCancelled value)? cancelled,
    TResult? Function(TransferConfirmationError value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TransferConfirmationInitial value)? initial,
    TResult Function(TransferConfirmationWaiting value)? waiting,
    TResult Function(TransferConfirmationSubmitting value)? submitting,
    TResult Function(TransferConfirmationConfirmed value)? confirmed,
    TResult Function(TransferConfirmationExpired value)? expired,
    TResult Function(TransferConfirmationCancelled value)? cancelled,
    TResult Function(TransferConfirmationError value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class TransferConfirmationInitial
    implements TransferConfirmationState {
  const factory TransferConfirmationInitial() =
      _$TransferConfirmationInitialImpl;
}

/// @nodoc
abstract class _$$TransferConfirmationWaitingImplCopyWith<$Res> {
  factory _$$TransferConfirmationWaitingImplCopyWith(
    _$TransferConfirmationWaitingImpl value,
    $Res Function(_$TransferConfirmationWaitingImpl) then,
  ) = __$$TransferConfirmationWaitingImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int remainingSeconds});
}

/// @nodoc
class __$$TransferConfirmationWaitingImplCopyWithImpl<$Res>
    extends
        _$TransferConfirmationStateCopyWithImpl<
          $Res,
          _$TransferConfirmationWaitingImpl
        >
    implements _$$TransferConfirmationWaitingImplCopyWith<$Res> {
  __$$TransferConfirmationWaitingImplCopyWithImpl(
    _$TransferConfirmationWaitingImpl _value,
    $Res Function(_$TransferConfirmationWaitingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferConfirmationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? remainingSeconds = null}) {
    return _then(
      _$TransferConfirmationWaitingImpl(
        remainingSeconds: null == remainingSeconds
            ? _value.remainingSeconds
            : remainingSeconds // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$TransferConfirmationWaitingImpl
    with DiagnosticableTreeMixin
    implements TransferConfirmationWaiting {
  const _$TransferConfirmationWaitingImpl({required this.remainingSeconds});

  @override
  final int remainingSeconds;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferConfirmationState.waiting(remainingSeconds: $remainingSeconds)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TransferConfirmationState.waiting'))
      ..add(DiagnosticsProperty('remainingSeconds', remainingSeconds));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferConfirmationWaitingImpl &&
            (identical(other.remainingSeconds, remainingSeconds) ||
                other.remainingSeconds == remainingSeconds));
  }

  @override
  int get hashCode => Object.hash(runtimeType, remainingSeconds);

  /// Create a copy of TransferConfirmationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransferConfirmationWaitingImplCopyWith<_$TransferConfirmationWaitingImpl>
  get copyWith =>
      __$$TransferConfirmationWaitingImplCopyWithImpl<
        _$TransferConfirmationWaitingImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(int remainingSeconds) waiting,
    required TResult Function() submitting,
    required TResult Function(Transaction transaction) confirmed,
    required TResult Function() expired,
    required TResult Function() cancelled,
    required TResult Function(String message, bool canRetry) error,
  }) {
    return waiting(remainingSeconds);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(int remainingSeconds)? waiting,
    TResult? Function()? submitting,
    TResult? Function(Transaction transaction)? confirmed,
    TResult? Function()? expired,
    TResult? Function()? cancelled,
    TResult? Function(String message, bool canRetry)? error,
  }) {
    return waiting?.call(remainingSeconds);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(int remainingSeconds)? waiting,
    TResult Function()? submitting,
    TResult Function(Transaction transaction)? confirmed,
    TResult Function()? expired,
    TResult Function()? cancelled,
    TResult Function(String message, bool canRetry)? error,
    required TResult orElse(),
  }) {
    if (waiting != null) {
      return waiting(remainingSeconds);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TransferConfirmationInitial value) initial,
    required TResult Function(TransferConfirmationWaiting value) waiting,
    required TResult Function(TransferConfirmationSubmitting value) submitting,
    required TResult Function(TransferConfirmationConfirmed value) confirmed,
    required TResult Function(TransferConfirmationExpired value) expired,
    required TResult Function(TransferConfirmationCancelled value) cancelled,
    required TResult Function(TransferConfirmationError value) error,
  }) {
    return waiting(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TransferConfirmationInitial value)? initial,
    TResult? Function(TransferConfirmationWaiting value)? waiting,
    TResult? Function(TransferConfirmationSubmitting value)? submitting,
    TResult? Function(TransferConfirmationConfirmed value)? confirmed,
    TResult? Function(TransferConfirmationExpired value)? expired,
    TResult? Function(TransferConfirmationCancelled value)? cancelled,
    TResult? Function(TransferConfirmationError value)? error,
  }) {
    return waiting?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TransferConfirmationInitial value)? initial,
    TResult Function(TransferConfirmationWaiting value)? waiting,
    TResult Function(TransferConfirmationSubmitting value)? submitting,
    TResult Function(TransferConfirmationConfirmed value)? confirmed,
    TResult Function(TransferConfirmationExpired value)? expired,
    TResult Function(TransferConfirmationCancelled value)? cancelled,
    TResult Function(TransferConfirmationError value)? error,
    required TResult orElse(),
  }) {
    if (waiting != null) {
      return waiting(this);
    }
    return orElse();
  }
}

abstract class TransferConfirmationWaiting
    implements TransferConfirmationState {
  const factory TransferConfirmationWaiting({
    required final int remainingSeconds,
  }) = _$TransferConfirmationWaitingImpl;

  int get remainingSeconds;

  /// Create a copy of TransferConfirmationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransferConfirmationWaitingImplCopyWith<_$TransferConfirmationWaitingImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TransferConfirmationSubmittingImplCopyWith<$Res> {
  factory _$$TransferConfirmationSubmittingImplCopyWith(
    _$TransferConfirmationSubmittingImpl value,
    $Res Function(_$TransferConfirmationSubmittingImpl) then,
  ) = __$$TransferConfirmationSubmittingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$TransferConfirmationSubmittingImplCopyWithImpl<$Res>
    extends
        _$TransferConfirmationStateCopyWithImpl<
          $Res,
          _$TransferConfirmationSubmittingImpl
        >
    implements _$$TransferConfirmationSubmittingImplCopyWith<$Res> {
  __$$TransferConfirmationSubmittingImplCopyWithImpl(
    _$TransferConfirmationSubmittingImpl _value,
    $Res Function(_$TransferConfirmationSubmittingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferConfirmationState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$TransferConfirmationSubmittingImpl
    with DiagnosticableTreeMixin
    implements TransferConfirmationSubmitting {
  const _$TransferConfirmationSubmittingImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferConfirmationState.submitting()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(
      DiagnosticsProperty('type', 'TransferConfirmationState.submitting'),
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferConfirmationSubmittingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(int remainingSeconds) waiting,
    required TResult Function() submitting,
    required TResult Function(Transaction transaction) confirmed,
    required TResult Function() expired,
    required TResult Function() cancelled,
    required TResult Function(String message, bool canRetry) error,
  }) {
    return submitting();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(int remainingSeconds)? waiting,
    TResult? Function()? submitting,
    TResult? Function(Transaction transaction)? confirmed,
    TResult? Function()? expired,
    TResult? Function()? cancelled,
    TResult? Function(String message, bool canRetry)? error,
  }) {
    return submitting?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(int remainingSeconds)? waiting,
    TResult Function()? submitting,
    TResult Function(Transaction transaction)? confirmed,
    TResult Function()? expired,
    TResult Function()? cancelled,
    TResult Function(String message, bool canRetry)? error,
    required TResult orElse(),
  }) {
    if (submitting != null) {
      return submitting();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TransferConfirmationInitial value) initial,
    required TResult Function(TransferConfirmationWaiting value) waiting,
    required TResult Function(TransferConfirmationSubmitting value) submitting,
    required TResult Function(TransferConfirmationConfirmed value) confirmed,
    required TResult Function(TransferConfirmationExpired value) expired,
    required TResult Function(TransferConfirmationCancelled value) cancelled,
    required TResult Function(TransferConfirmationError value) error,
  }) {
    return submitting(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TransferConfirmationInitial value)? initial,
    TResult? Function(TransferConfirmationWaiting value)? waiting,
    TResult? Function(TransferConfirmationSubmitting value)? submitting,
    TResult? Function(TransferConfirmationConfirmed value)? confirmed,
    TResult? Function(TransferConfirmationExpired value)? expired,
    TResult? Function(TransferConfirmationCancelled value)? cancelled,
    TResult? Function(TransferConfirmationError value)? error,
  }) {
    return submitting?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TransferConfirmationInitial value)? initial,
    TResult Function(TransferConfirmationWaiting value)? waiting,
    TResult Function(TransferConfirmationSubmitting value)? submitting,
    TResult Function(TransferConfirmationConfirmed value)? confirmed,
    TResult Function(TransferConfirmationExpired value)? expired,
    TResult Function(TransferConfirmationCancelled value)? cancelled,
    TResult Function(TransferConfirmationError value)? error,
    required TResult orElse(),
  }) {
    if (submitting != null) {
      return submitting(this);
    }
    return orElse();
  }
}

abstract class TransferConfirmationSubmitting
    implements TransferConfirmationState {
  const factory TransferConfirmationSubmitting() =
      _$TransferConfirmationSubmittingImpl;
}

/// @nodoc
abstract class _$$TransferConfirmationConfirmedImplCopyWith<$Res> {
  factory _$$TransferConfirmationConfirmedImplCopyWith(
    _$TransferConfirmationConfirmedImpl value,
    $Res Function(_$TransferConfirmationConfirmedImpl) then,
  ) = __$$TransferConfirmationConfirmedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Transaction transaction});

  $TransactionCopyWith<$Res> get transaction;
}

/// @nodoc
class __$$TransferConfirmationConfirmedImplCopyWithImpl<$Res>
    extends
        _$TransferConfirmationStateCopyWithImpl<
          $Res,
          _$TransferConfirmationConfirmedImpl
        >
    implements _$$TransferConfirmationConfirmedImplCopyWith<$Res> {
  __$$TransferConfirmationConfirmedImplCopyWithImpl(
    _$TransferConfirmationConfirmedImpl _value,
    $Res Function(_$TransferConfirmationConfirmedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferConfirmationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? transaction = null}) {
    return _then(
      _$TransferConfirmationConfirmedImpl(
        transaction: null == transaction
            ? _value.transaction
            : transaction // ignore: cast_nullable_to_non_nullable
                  as Transaction,
      ),
    );
  }

  /// Create a copy of TransferConfirmationState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TransactionCopyWith<$Res> get transaction {
    return $TransactionCopyWith<$Res>(_value.transaction, (value) {
      return _then(_value.copyWith(transaction: value));
    });
  }
}

/// @nodoc

class _$TransferConfirmationConfirmedImpl
    with DiagnosticableTreeMixin
    implements TransferConfirmationConfirmed {
  const _$TransferConfirmationConfirmedImpl({required this.transaction});

  @override
  final Transaction transaction;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferConfirmationState.confirmed(transaction: $transaction)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TransferConfirmationState.confirmed'))
      ..add(DiagnosticsProperty('transaction', transaction));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferConfirmationConfirmedImpl &&
            (identical(other.transaction, transaction) ||
                other.transaction == transaction));
  }

  @override
  int get hashCode => Object.hash(runtimeType, transaction);

  /// Create a copy of TransferConfirmationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransferConfirmationConfirmedImplCopyWith<
    _$TransferConfirmationConfirmedImpl
  >
  get copyWith =>
      __$$TransferConfirmationConfirmedImplCopyWithImpl<
        _$TransferConfirmationConfirmedImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(int remainingSeconds) waiting,
    required TResult Function() submitting,
    required TResult Function(Transaction transaction) confirmed,
    required TResult Function() expired,
    required TResult Function() cancelled,
    required TResult Function(String message, bool canRetry) error,
  }) {
    return confirmed(transaction);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(int remainingSeconds)? waiting,
    TResult? Function()? submitting,
    TResult? Function(Transaction transaction)? confirmed,
    TResult? Function()? expired,
    TResult? Function()? cancelled,
    TResult? Function(String message, bool canRetry)? error,
  }) {
    return confirmed?.call(transaction);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(int remainingSeconds)? waiting,
    TResult Function()? submitting,
    TResult Function(Transaction transaction)? confirmed,
    TResult Function()? expired,
    TResult Function()? cancelled,
    TResult Function(String message, bool canRetry)? error,
    required TResult orElse(),
  }) {
    if (confirmed != null) {
      return confirmed(transaction);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TransferConfirmationInitial value) initial,
    required TResult Function(TransferConfirmationWaiting value) waiting,
    required TResult Function(TransferConfirmationSubmitting value) submitting,
    required TResult Function(TransferConfirmationConfirmed value) confirmed,
    required TResult Function(TransferConfirmationExpired value) expired,
    required TResult Function(TransferConfirmationCancelled value) cancelled,
    required TResult Function(TransferConfirmationError value) error,
  }) {
    return confirmed(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TransferConfirmationInitial value)? initial,
    TResult? Function(TransferConfirmationWaiting value)? waiting,
    TResult? Function(TransferConfirmationSubmitting value)? submitting,
    TResult? Function(TransferConfirmationConfirmed value)? confirmed,
    TResult? Function(TransferConfirmationExpired value)? expired,
    TResult? Function(TransferConfirmationCancelled value)? cancelled,
    TResult? Function(TransferConfirmationError value)? error,
  }) {
    return confirmed?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TransferConfirmationInitial value)? initial,
    TResult Function(TransferConfirmationWaiting value)? waiting,
    TResult Function(TransferConfirmationSubmitting value)? submitting,
    TResult Function(TransferConfirmationConfirmed value)? confirmed,
    TResult Function(TransferConfirmationExpired value)? expired,
    TResult Function(TransferConfirmationCancelled value)? cancelled,
    TResult Function(TransferConfirmationError value)? error,
    required TResult orElse(),
  }) {
    if (confirmed != null) {
      return confirmed(this);
    }
    return orElse();
  }
}

abstract class TransferConfirmationConfirmed
    implements TransferConfirmationState {
  const factory TransferConfirmationConfirmed({
    required final Transaction transaction,
  }) = _$TransferConfirmationConfirmedImpl;

  Transaction get transaction;

  /// Create a copy of TransferConfirmationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransferConfirmationConfirmedImplCopyWith<
    _$TransferConfirmationConfirmedImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TransferConfirmationExpiredImplCopyWith<$Res> {
  factory _$$TransferConfirmationExpiredImplCopyWith(
    _$TransferConfirmationExpiredImpl value,
    $Res Function(_$TransferConfirmationExpiredImpl) then,
  ) = __$$TransferConfirmationExpiredImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$TransferConfirmationExpiredImplCopyWithImpl<$Res>
    extends
        _$TransferConfirmationStateCopyWithImpl<
          $Res,
          _$TransferConfirmationExpiredImpl
        >
    implements _$$TransferConfirmationExpiredImplCopyWith<$Res> {
  __$$TransferConfirmationExpiredImplCopyWithImpl(
    _$TransferConfirmationExpiredImpl _value,
    $Res Function(_$TransferConfirmationExpiredImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferConfirmationState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$TransferConfirmationExpiredImpl
    with DiagnosticableTreeMixin
    implements TransferConfirmationExpired {
  const _$TransferConfirmationExpiredImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferConfirmationState.expired()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TransferConfirmationState.expired'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferConfirmationExpiredImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(int remainingSeconds) waiting,
    required TResult Function() submitting,
    required TResult Function(Transaction transaction) confirmed,
    required TResult Function() expired,
    required TResult Function() cancelled,
    required TResult Function(String message, bool canRetry) error,
  }) {
    return expired();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(int remainingSeconds)? waiting,
    TResult? Function()? submitting,
    TResult? Function(Transaction transaction)? confirmed,
    TResult? Function()? expired,
    TResult? Function()? cancelled,
    TResult? Function(String message, bool canRetry)? error,
  }) {
    return expired?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(int remainingSeconds)? waiting,
    TResult Function()? submitting,
    TResult Function(Transaction transaction)? confirmed,
    TResult Function()? expired,
    TResult Function()? cancelled,
    TResult Function(String message, bool canRetry)? error,
    required TResult orElse(),
  }) {
    if (expired != null) {
      return expired();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TransferConfirmationInitial value) initial,
    required TResult Function(TransferConfirmationWaiting value) waiting,
    required TResult Function(TransferConfirmationSubmitting value) submitting,
    required TResult Function(TransferConfirmationConfirmed value) confirmed,
    required TResult Function(TransferConfirmationExpired value) expired,
    required TResult Function(TransferConfirmationCancelled value) cancelled,
    required TResult Function(TransferConfirmationError value) error,
  }) {
    return expired(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TransferConfirmationInitial value)? initial,
    TResult? Function(TransferConfirmationWaiting value)? waiting,
    TResult? Function(TransferConfirmationSubmitting value)? submitting,
    TResult? Function(TransferConfirmationConfirmed value)? confirmed,
    TResult? Function(TransferConfirmationExpired value)? expired,
    TResult? Function(TransferConfirmationCancelled value)? cancelled,
    TResult? Function(TransferConfirmationError value)? error,
  }) {
    return expired?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TransferConfirmationInitial value)? initial,
    TResult Function(TransferConfirmationWaiting value)? waiting,
    TResult Function(TransferConfirmationSubmitting value)? submitting,
    TResult Function(TransferConfirmationConfirmed value)? confirmed,
    TResult Function(TransferConfirmationExpired value)? expired,
    TResult Function(TransferConfirmationCancelled value)? cancelled,
    TResult Function(TransferConfirmationError value)? error,
    required TResult orElse(),
  }) {
    if (expired != null) {
      return expired(this);
    }
    return orElse();
  }
}

abstract class TransferConfirmationExpired
    implements TransferConfirmationState {
  const factory TransferConfirmationExpired() =
      _$TransferConfirmationExpiredImpl;
}

/// @nodoc
abstract class _$$TransferConfirmationCancelledImplCopyWith<$Res> {
  factory _$$TransferConfirmationCancelledImplCopyWith(
    _$TransferConfirmationCancelledImpl value,
    $Res Function(_$TransferConfirmationCancelledImpl) then,
  ) = __$$TransferConfirmationCancelledImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$TransferConfirmationCancelledImplCopyWithImpl<$Res>
    extends
        _$TransferConfirmationStateCopyWithImpl<
          $Res,
          _$TransferConfirmationCancelledImpl
        >
    implements _$$TransferConfirmationCancelledImplCopyWith<$Res> {
  __$$TransferConfirmationCancelledImplCopyWithImpl(
    _$TransferConfirmationCancelledImpl _value,
    $Res Function(_$TransferConfirmationCancelledImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferConfirmationState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$TransferConfirmationCancelledImpl
    with DiagnosticableTreeMixin
    implements TransferConfirmationCancelled {
  const _$TransferConfirmationCancelledImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferConfirmationState.cancelled()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TransferConfirmationState.cancelled'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferConfirmationCancelledImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(int remainingSeconds) waiting,
    required TResult Function() submitting,
    required TResult Function(Transaction transaction) confirmed,
    required TResult Function() expired,
    required TResult Function() cancelled,
    required TResult Function(String message, bool canRetry) error,
  }) {
    return cancelled();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(int remainingSeconds)? waiting,
    TResult? Function()? submitting,
    TResult? Function(Transaction transaction)? confirmed,
    TResult? Function()? expired,
    TResult? Function()? cancelled,
    TResult? Function(String message, bool canRetry)? error,
  }) {
    return cancelled?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(int remainingSeconds)? waiting,
    TResult Function()? submitting,
    TResult Function(Transaction transaction)? confirmed,
    TResult Function()? expired,
    TResult Function()? cancelled,
    TResult Function(String message, bool canRetry)? error,
    required TResult orElse(),
  }) {
    if (cancelled != null) {
      return cancelled();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TransferConfirmationInitial value) initial,
    required TResult Function(TransferConfirmationWaiting value) waiting,
    required TResult Function(TransferConfirmationSubmitting value) submitting,
    required TResult Function(TransferConfirmationConfirmed value) confirmed,
    required TResult Function(TransferConfirmationExpired value) expired,
    required TResult Function(TransferConfirmationCancelled value) cancelled,
    required TResult Function(TransferConfirmationError value) error,
  }) {
    return cancelled(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TransferConfirmationInitial value)? initial,
    TResult? Function(TransferConfirmationWaiting value)? waiting,
    TResult? Function(TransferConfirmationSubmitting value)? submitting,
    TResult? Function(TransferConfirmationConfirmed value)? confirmed,
    TResult? Function(TransferConfirmationExpired value)? expired,
    TResult? Function(TransferConfirmationCancelled value)? cancelled,
    TResult? Function(TransferConfirmationError value)? error,
  }) {
    return cancelled?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TransferConfirmationInitial value)? initial,
    TResult Function(TransferConfirmationWaiting value)? waiting,
    TResult Function(TransferConfirmationSubmitting value)? submitting,
    TResult Function(TransferConfirmationConfirmed value)? confirmed,
    TResult Function(TransferConfirmationExpired value)? expired,
    TResult Function(TransferConfirmationCancelled value)? cancelled,
    TResult Function(TransferConfirmationError value)? error,
    required TResult orElse(),
  }) {
    if (cancelled != null) {
      return cancelled(this);
    }
    return orElse();
  }
}

abstract class TransferConfirmationCancelled
    implements TransferConfirmationState {
  const factory TransferConfirmationCancelled() =
      _$TransferConfirmationCancelledImpl;
}

/// @nodoc
abstract class _$$TransferConfirmationErrorImplCopyWith<$Res> {
  factory _$$TransferConfirmationErrorImplCopyWith(
    _$TransferConfirmationErrorImpl value,
    $Res Function(_$TransferConfirmationErrorImpl) then,
  ) = __$$TransferConfirmationErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message, bool canRetry});
}

/// @nodoc
class __$$TransferConfirmationErrorImplCopyWithImpl<$Res>
    extends
        _$TransferConfirmationStateCopyWithImpl<
          $Res,
          _$TransferConfirmationErrorImpl
        >
    implements _$$TransferConfirmationErrorImplCopyWith<$Res> {
  __$$TransferConfirmationErrorImplCopyWithImpl(
    _$TransferConfirmationErrorImpl _value,
    $Res Function(_$TransferConfirmationErrorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferConfirmationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null, Object? canRetry = null}) {
    return _then(
      _$TransferConfirmationErrorImpl(
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        canRetry: null == canRetry
            ? _value.canRetry
            : canRetry // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$TransferConfirmationErrorImpl
    with DiagnosticableTreeMixin
    implements TransferConfirmationError {
  const _$TransferConfirmationErrorImpl({
    required this.message,
    this.canRetry = false,
  });

  @override
  final String message;
  @override
  @JsonKey()
  final bool canRetry;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferConfirmationState.error(message: $message, canRetry: $canRetry)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TransferConfirmationState.error'))
      ..add(DiagnosticsProperty('message', message))
      ..add(DiagnosticsProperty('canRetry', canRetry));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferConfirmationErrorImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.canRetry, canRetry) ||
                other.canRetry == canRetry));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, canRetry);

  /// Create a copy of TransferConfirmationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransferConfirmationErrorImplCopyWith<_$TransferConfirmationErrorImpl>
  get copyWith =>
      __$$TransferConfirmationErrorImplCopyWithImpl<
        _$TransferConfirmationErrorImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(int remainingSeconds) waiting,
    required TResult Function() submitting,
    required TResult Function(Transaction transaction) confirmed,
    required TResult Function() expired,
    required TResult Function() cancelled,
    required TResult Function(String message, bool canRetry) error,
  }) {
    return error(message, canRetry);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(int remainingSeconds)? waiting,
    TResult? Function()? submitting,
    TResult? Function(Transaction transaction)? confirmed,
    TResult? Function()? expired,
    TResult? Function()? cancelled,
    TResult? Function(String message, bool canRetry)? error,
  }) {
    return error?.call(message, canRetry);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(int remainingSeconds)? waiting,
    TResult Function()? submitting,
    TResult Function(Transaction transaction)? confirmed,
    TResult Function()? expired,
    TResult Function()? cancelled,
    TResult Function(String message, bool canRetry)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message, canRetry);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TransferConfirmationInitial value) initial,
    required TResult Function(TransferConfirmationWaiting value) waiting,
    required TResult Function(TransferConfirmationSubmitting value) submitting,
    required TResult Function(TransferConfirmationConfirmed value) confirmed,
    required TResult Function(TransferConfirmationExpired value) expired,
    required TResult Function(TransferConfirmationCancelled value) cancelled,
    required TResult Function(TransferConfirmationError value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TransferConfirmationInitial value)? initial,
    TResult? Function(TransferConfirmationWaiting value)? waiting,
    TResult? Function(TransferConfirmationSubmitting value)? submitting,
    TResult? Function(TransferConfirmationConfirmed value)? confirmed,
    TResult? Function(TransferConfirmationExpired value)? expired,
    TResult? Function(TransferConfirmationCancelled value)? cancelled,
    TResult? Function(TransferConfirmationError value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TransferConfirmationInitial value)? initial,
    TResult Function(TransferConfirmationWaiting value)? waiting,
    TResult Function(TransferConfirmationSubmitting value)? submitting,
    TResult Function(TransferConfirmationConfirmed value)? confirmed,
    TResult Function(TransferConfirmationExpired value)? expired,
    TResult Function(TransferConfirmationCancelled value)? cancelled,
    TResult Function(TransferConfirmationError value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class TransferConfirmationError implements TransferConfirmationState {
  const factory TransferConfirmationError({
    required final String message,
    final bool canRetry,
  }) = _$TransferConfirmationErrorImpl;

  String get message;
  bool get canRetry;

  /// Create a copy of TransferConfirmationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransferConfirmationErrorImplCopyWith<_$TransferConfirmationErrorImpl>
  get copyWith => throw _privateConstructorUsedError;
}
