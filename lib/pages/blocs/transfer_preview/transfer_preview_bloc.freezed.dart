// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transfer_preview_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$TransferPreviewEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String fromCountryId,
      String toCountryId,
      double amount,
      bool includeFee,
      String paymentTypeId,
      String receivingTypeId,
      String recipientName,
      String recipientPhone,
    )
    loadPreview,
    required TResult Function() confirmTransfer,
    required TResult Function() retry,
    required TResult Function() reset,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String fromCountryId,
      String toCountryId,
      double amount,
      bool includeFee,
      String paymentTypeId,
      String receivingTypeId,
      String recipientName,
      String recipientPhone,
    )?
    loadPreview,
    TResult? Function()? confirmTransfer,
    TResult? Function()? retry,
    TResult? Function()? reset,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String fromCountryId,
      String toCountryId,
      double amount,
      bool includeFee,
      String paymentTypeId,
      String receivingTypeId,
      String recipientName,
      String recipientPhone,
    )?
    loadPreview,
    TResult Function()? confirmTransfer,
    TResult Function()? retry,
    TResult Function()? reset,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadPreview value) loadPreview,
    required TResult Function(_ConfirmTransfer value) confirmTransfer,
    required TResult Function(_Retry value) retry,
    required TResult Function(_Reset value) reset,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadPreview value)? loadPreview,
    TResult? Function(_ConfirmTransfer value)? confirmTransfer,
    TResult? Function(_Retry value)? retry,
    TResult? Function(_Reset value)? reset,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadPreview value)? loadPreview,
    TResult Function(_ConfirmTransfer value)? confirmTransfer,
    TResult Function(_Retry value)? retry,
    TResult Function(_Reset value)? reset,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransferPreviewEventCopyWith<$Res> {
  factory $TransferPreviewEventCopyWith(
    TransferPreviewEvent value,
    $Res Function(TransferPreviewEvent) then,
  ) = _$TransferPreviewEventCopyWithImpl<$Res, TransferPreviewEvent>;
}

/// @nodoc
class _$TransferPreviewEventCopyWithImpl<
  $Res,
  $Val extends TransferPreviewEvent
>
    implements $TransferPreviewEventCopyWith<$Res> {
  _$TransferPreviewEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransferPreviewEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$LoadPreviewImplCopyWith<$Res> {
  factory _$$LoadPreviewImplCopyWith(
    _$LoadPreviewImpl value,
    $Res Function(_$LoadPreviewImpl) then,
  ) = __$$LoadPreviewImplCopyWithImpl<$Res>;
  @useResult
  $Res call({
    String fromCountryId,
    String toCountryId,
    double amount,
    bool includeFee,
    String paymentTypeId,
    String receivingTypeId,
    String recipientName,
    String recipientPhone,
  });
}

/// @nodoc
class __$$LoadPreviewImplCopyWithImpl<$Res>
    extends _$TransferPreviewEventCopyWithImpl<$Res, _$LoadPreviewImpl>
    implements _$$LoadPreviewImplCopyWith<$Res> {
  __$$LoadPreviewImplCopyWithImpl(
    _$LoadPreviewImpl _value,
    $Res Function(_$LoadPreviewImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferPreviewEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fromCountryId = null,
    Object? toCountryId = null,
    Object? amount = null,
    Object? includeFee = null,
    Object? paymentTypeId = null,
    Object? receivingTypeId = null,
    Object? recipientName = null,
    Object? recipientPhone = null,
  }) {
    return _then(
      _$LoadPreviewImpl(
        fromCountryId: null == fromCountryId
            ? _value.fromCountryId
            : fromCountryId // ignore: cast_nullable_to_non_nullable
                  as String,
        toCountryId: null == toCountryId
            ? _value.toCountryId
            : toCountryId // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
        includeFee: null == includeFee
            ? _value.includeFee
            : includeFee // ignore: cast_nullable_to_non_nullable
                  as bool,
        paymentTypeId: null == paymentTypeId
            ? _value.paymentTypeId
            : paymentTypeId // ignore: cast_nullable_to_non_nullable
                  as String,
        receivingTypeId: null == receivingTypeId
            ? _value.receivingTypeId
            : receivingTypeId // ignore: cast_nullable_to_non_nullable
                  as String,
        recipientName: null == recipientName
            ? _value.recipientName
            : recipientName // ignore: cast_nullable_to_non_nullable
                  as String,
        recipientPhone: null == recipientPhone
            ? _value.recipientPhone
            : recipientPhone // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$LoadPreviewImpl with DiagnosticableTreeMixin implements _LoadPreview {
  const _$LoadPreviewImpl({
    required this.fromCountryId,
    required this.toCountryId,
    required this.amount,
    required this.includeFee,
    required this.paymentTypeId,
    required this.receivingTypeId,
    required this.recipientName,
    required this.recipientPhone,
  });

  @override
  final String fromCountryId;
  @override
  final String toCountryId;
  @override
  final double amount;
  @override
  final bool includeFee;
  @override
  final String paymentTypeId;
  @override
  final String receivingTypeId;
  @override
  final String recipientName;
  @override
  final String recipientPhone;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferPreviewEvent.loadPreview(fromCountryId: $fromCountryId, toCountryId: $toCountryId, amount: $amount, includeFee: $includeFee, paymentTypeId: $paymentTypeId, receivingTypeId: $receivingTypeId, recipientName: $recipientName, recipientPhone: $recipientPhone)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TransferPreviewEvent.loadPreview'))
      ..add(DiagnosticsProperty('fromCountryId', fromCountryId))
      ..add(DiagnosticsProperty('toCountryId', toCountryId))
      ..add(DiagnosticsProperty('amount', amount))
      ..add(DiagnosticsProperty('includeFee', includeFee))
      ..add(DiagnosticsProperty('paymentTypeId', paymentTypeId))
      ..add(DiagnosticsProperty('receivingTypeId', receivingTypeId))
      ..add(DiagnosticsProperty('recipientName', recipientName))
      ..add(DiagnosticsProperty('recipientPhone', recipientPhone));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadPreviewImpl &&
            (identical(other.fromCountryId, fromCountryId) ||
                other.fromCountryId == fromCountryId) &&
            (identical(other.toCountryId, toCountryId) ||
                other.toCountryId == toCountryId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.includeFee, includeFee) ||
                other.includeFee == includeFee) &&
            (identical(other.paymentTypeId, paymentTypeId) ||
                other.paymentTypeId == paymentTypeId) &&
            (identical(other.receivingTypeId, receivingTypeId) ||
                other.receivingTypeId == receivingTypeId) &&
            (identical(other.recipientName, recipientName) ||
                other.recipientName == recipientName) &&
            (identical(other.recipientPhone, recipientPhone) ||
                other.recipientPhone == recipientPhone));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    fromCountryId,
    toCountryId,
    amount,
    includeFee,
    paymentTypeId,
    receivingTypeId,
    recipientName,
    recipientPhone,
  );

  /// Create a copy of TransferPreviewEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadPreviewImplCopyWith<_$LoadPreviewImpl> get copyWith =>
      __$$LoadPreviewImplCopyWithImpl<_$LoadPreviewImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String fromCountryId,
      String toCountryId,
      double amount,
      bool includeFee,
      String paymentTypeId,
      String receivingTypeId,
      String recipientName,
      String recipientPhone,
    )
    loadPreview,
    required TResult Function() confirmTransfer,
    required TResult Function() retry,
    required TResult Function() reset,
  }) {
    return loadPreview(
      fromCountryId,
      toCountryId,
      amount,
      includeFee,
      paymentTypeId,
      receivingTypeId,
      recipientName,
      recipientPhone,
    );
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String fromCountryId,
      String toCountryId,
      double amount,
      bool includeFee,
      String paymentTypeId,
      String receivingTypeId,
      String recipientName,
      String recipientPhone,
    )?
    loadPreview,
    TResult? Function()? confirmTransfer,
    TResult? Function()? retry,
    TResult? Function()? reset,
  }) {
    return loadPreview?.call(
      fromCountryId,
      toCountryId,
      amount,
      includeFee,
      paymentTypeId,
      receivingTypeId,
      recipientName,
      recipientPhone,
    );
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String fromCountryId,
      String toCountryId,
      double amount,
      bool includeFee,
      String paymentTypeId,
      String receivingTypeId,
      String recipientName,
      String recipientPhone,
    )?
    loadPreview,
    TResult Function()? confirmTransfer,
    TResult Function()? retry,
    TResult Function()? reset,
    required TResult orElse(),
  }) {
    if (loadPreview != null) {
      return loadPreview(
        fromCountryId,
        toCountryId,
        amount,
        includeFee,
        paymentTypeId,
        receivingTypeId,
        recipientName,
        recipientPhone,
      );
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadPreview value) loadPreview,
    required TResult Function(_ConfirmTransfer value) confirmTransfer,
    required TResult Function(_Retry value) retry,
    required TResult Function(_Reset value) reset,
  }) {
    return loadPreview(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadPreview value)? loadPreview,
    TResult? Function(_ConfirmTransfer value)? confirmTransfer,
    TResult? Function(_Retry value)? retry,
    TResult? Function(_Reset value)? reset,
  }) {
    return loadPreview?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadPreview value)? loadPreview,
    TResult Function(_ConfirmTransfer value)? confirmTransfer,
    TResult Function(_Retry value)? retry,
    TResult Function(_Reset value)? reset,
    required TResult orElse(),
  }) {
    if (loadPreview != null) {
      return loadPreview(this);
    }
    return orElse();
  }
}

abstract class _LoadPreview implements TransferPreviewEvent {
  const factory _LoadPreview({
    required final String fromCountryId,
    required final String toCountryId,
    required final double amount,
    required final bool includeFee,
    required final String paymentTypeId,
    required final String receivingTypeId,
    required final String recipientName,
    required final String recipientPhone,
  }) = _$LoadPreviewImpl;

  String get fromCountryId;
  String get toCountryId;
  double get amount;
  bool get includeFee;
  String get paymentTypeId;
  String get receivingTypeId;
  String get recipientName;
  String get recipientPhone;

  /// Create a copy of TransferPreviewEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoadPreviewImplCopyWith<_$LoadPreviewImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ConfirmTransferImplCopyWith<$Res> {
  factory _$$ConfirmTransferImplCopyWith(
    _$ConfirmTransferImpl value,
    $Res Function(_$ConfirmTransferImpl) then,
  ) = __$$ConfirmTransferImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ConfirmTransferImplCopyWithImpl<$Res>
    extends _$TransferPreviewEventCopyWithImpl<$Res, _$ConfirmTransferImpl>
    implements _$$ConfirmTransferImplCopyWith<$Res> {
  __$$ConfirmTransferImplCopyWithImpl(
    _$ConfirmTransferImpl _value,
    $Res Function(_$ConfirmTransferImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferPreviewEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ConfirmTransferImpl
    with DiagnosticableTreeMixin
    implements _ConfirmTransfer {
  const _$ConfirmTransferImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferPreviewEvent.confirmTransfer()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(
      DiagnosticsProperty('type', 'TransferPreviewEvent.confirmTransfer'),
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ConfirmTransferImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String fromCountryId,
      String toCountryId,
      double amount,
      bool includeFee,
      String paymentTypeId,
      String receivingTypeId,
      String recipientName,
      String recipientPhone,
    )
    loadPreview,
    required TResult Function() confirmTransfer,
    required TResult Function() retry,
    required TResult Function() reset,
  }) {
    return confirmTransfer();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String fromCountryId,
      String toCountryId,
      double amount,
      bool includeFee,
      String paymentTypeId,
      String receivingTypeId,
      String recipientName,
      String recipientPhone,
    )?
    loadPreview,
    TResult? Function()? confirmTransfer,
    TResult? Function()? retry,
    TResult? Function()? reset,
  }) {
    return confirmTransfer?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String fromCountryId,
      String toCountryId,
      double amount,
      bool includeFee,
      String paymentTypeId,
      String receivingTypeId,
      String recipientName,
      String recipientPhone,
    )?
    loadPreview,
    TResult Function()? confirmTransfer,
    TResult Function()? retry,
    TResult Function()? reset,
    required TResult orElse(),
  }) {
    if (confirmTransfer != null) {
      return confirmTransfer();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadPreview value) loadPreview,
    required TResult Function(_ConfirmTransfer value) confirmTransfer,
    required TResult Function(_Retry value) retry,
    required TResult Function(_Reset value) reset,
  }) {
    return confirmTransfer(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadPreview value)? loadPreview,
    TResult? Function(_ConfirmTransfer value)? confirmTransfer,
    TResult? Function(_Retry value)? retry,
    TResult? Function(_Reset value)? reset,
  }) {
    return confirmTransfer?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadPreview value)? loadPreview,
    TResult Function(_ConfirmTransfer value)? confirmTransfer,
    TResult Function(_Retry value)? retry,
    TResult Function(_Reset value)? reset,
    required TResult orElse(),
  }) {
    if (confirmTransfer != null) {
      return confirmTransfer(this);
    }
    return orElse();
  }
}

abstract class _ConfirmTransfer implements TransferPreviewEvent {
  const factory _ConfirmTransfer() = _$ConfirmTransferImpl;
}

/// @nodoc
abstract class _$$RetryImplCopyWith<$Res> {
  factory _$$RetryImplCopyWith(
    _$RetryImpl value,
    $Res Function(_$RetryImpl) then,
  ) = __$$RetryImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$RetryImplCopyWithImpl<$Res>
    extends _$TransferPreviewEventCopyWithImpl<$Res, _$RetryImpl>
    implements _$$RetryImplCopyWith<$Res> {
  __$$RetryImplCopyWithImpl(
    _$RetryImpl _value,
    $Res Function(_$RetryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferPreviewEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$RetryImpl with DiagnosticableTreeMixin implements _Retry {
  const _$RetryImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferPreviewEvent.retry()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(DiagnosticsProperty('type', 'TransferPreviewEvent.retry'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$RetryImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String fromCountryId,
      String toCountryId,
      double amount,
      bool includeFee,
      String paymentTypeId,
      String receivingTypeId,
      String recipientName,
      String recipientPhone,
    )
    loadPreview,
    required TResult Function() confirmTransfer,
    required TResult Function() retry,
    required TResult Function() reset,
  }) {
    return retry();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String fromCountryId,
      String toCountryId,
      double amount,
      bool includeFee,
      String paymentTypeId,
      String receivingTypeId,
      String recipientName,
      String recipientPhone,
    )?
    loadPreview,
    TResult? Function()? confirmTransfer,
    TResult? Function()? retry,
    TResult? Function()? reset,
  }) {
    return retry?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String fromCountryId,
      String toCountryId,
      double amount,
      bool includeFee,
      String paymentTypeId,
      String receivingTypeId,
      String recipientName,
      String recipientPhone,
    )?
    loadPreview,
    TResult Function()? confirmTransfer,
    TResult Function()? retry,
    TResult Function()? reset,
    required TResult orElse(),
  }) {
    if (retry != null) {
      return retry();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadPreview value) loadPreview,
    required TResult Function(_ConfirmTransfer value) confirmTransfer,
    required TResult Function(_Retry value) retry,
    required TResult Function(_Reset value) reset,
  }) {
    return retry(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadPreview value)? loadPreview,
    TResult? Function(_ConfirmTransfer value)? confirmTransfer,
    TResult? Function(_Retry value)? retry,
    TResult? Function(_Reset value)? reset,
  }) {
    return retry?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadPreview value)? loadPreview,
    TResult Function(_ConfirmTransfer value)? confirmTransfer,
    TResult Function(_Retry value)? retry,
    TResult Function(_Reset value)? reset,
    required TResult orElse(),
  }) {
    if (retry != null) {
      return retry(this);
    }
    return orElse();
  }
}

abstract class _Retry implements TransferPreviewEvent {
  const factory _Retry() = _$RetryImpl;
}

/// @nodoc
abstract class _$$ResetImplCopyWith<$Res> {
  factory _$$ResetImplCopyWith(
    _$ResetImpl value,
    $Res Function(_$ResetImpl) then,
  ) = __$$ResetImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ResetImplCopyWithImpl<$Res>
    extends _$TransferPreviewEventCopyWithImpl<$Res, _$ResetImpl>
    implements _$$ResetImplCopyWith<$Res> {
  __$$ResetImplCopyWithImpl(
    _$ResetImpl _value,
    $Res Function(_$ResetImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferPreviewEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ResetImpl with DiagnosticableTreeMixin implements _Reset {
  const _$ResetImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferPreviewEvent.reset()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(DiagnosticsProperty('type', 'TransferPreviewEvent.reset'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ResetImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String fromCountryId,
      String toCountryId,
      double amount,
      bool includeFee,
      String paymentTypeId,
      String receivingTypeId,
      String recipientName,
      String recipientPhone,
    )
    loadPreview,
    required TResult Function() confirmTransfer,
    required TResult Function() retry,
    required TResult Function() reset,
  }) {
    return reset();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String fromCountryId,
      String toCountryId,
      double amount,
      bool includeFee,
      String paymentTypeId,
      String receivingTypeId,
      String recipientName,
      String recipientPhone,
    )?
    loadPreview,
    TResult? Function()? confirmTransfer,
    TResult? Function()? retry,
    TResult? Function()? reset,
  }) {
    return reset?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String fromCountryId,
      String toCountryId,
      double amount,
      bool includeFee,
      String paymentTypeId,
      String receivingTypeId,
      String recipientName,
      String recipientPhone,
    )?
    loadPreview,
    TResult Function()? confirmTransfer,
    TResult Function()? retry,
    TResult Function()? reset,
    required TResult orElse(),
  }) {
    if (reset != null) {
      return reset();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadPreview value) loadPreview,
    required TResult Function(_ConfirmTransfer value) confirmTransfer,
    required TResult Function(_Retry value) retry,
    required TResult Function(_Reset value) reset,
  }) {
    return reset(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadPreview value)? loadPreview,
    TResult? Function(_ConfirmTransfer value)? confirmTransfer,
    TResult? Function(_Retry value)? retry,
    TResult? Function(_Reset value)? reset,
  }) {
    return reset?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadPreview value)? loadPreview,
    TResult Function(_ConfirmTransfer value)? confirmTransfer,
    TResult Function(_Retry value)? retry,
    TResult Function(_Reset value)? reset,
    required TResult orElse(),
  }) {
    if (reset != null) {
      return reset(this);
    }
    return orElse();
  }
}

abstract class _Reset implements TransferPreviewEvent {
  const factory _Reset() = _$ResetImpl;
}

/// @nodoc
mixin _$TransferPreviewState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(TransferPreviewResponse preview) loaded,
    required TResult Function(TransferPreviewResponse preview) confirmed,
    required TResult Function(String message, _PreviewRequest? lastRequest)
    error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(TransferPreviewResponse preview)? loaded,
    TResult? Function(TransferPreviewResponse preview)? confirmed,
    TResult? Function(String message, _PreviewRequest? lastRequest)? error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(TransferPreviewResponse preview)? loaded,
    TResult Function(TransferPreviewResponse preview)? confirmed,
    TResult Function(String message, _PreviewRequest? lastRequest)? error,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TransferPreviewInitial value) initial,
    required TResult Function(TransferPreviewLoading value) loading,
    required TResult Function(TransferPreviewLoaded value) loaded,
    required TResult Function(TransferPreviewConfirmed value) confirmed,
    required TResult Function(TransferPreviewError value) error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TransferPreviewInitial value)? initial,
    TResult? Function(TransferPreviewLoading value)? loading,
    TResult? Function(TransferPreviewLoaded value)? loaded,
    TResult? Function(TransferPreviewConfirmed value)? confirmed,
    TResult? Function(TransferPreviewError value)? error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TransferPreviewInitial value)? initial,
    TResult Function(TransferPreviewLoading value)? loading,
    TResult Function(TransferPreviewLoaded value)? loaded,
    TResult Function(TransferPreviewConfirmed value)? confirmed,
    TResult Function(TransferPreviewError value)? error,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransferPreviewStateCopyWith<$Res> {
  factory $TransferPreviewStateCopyWith(
    TransferPreviewState value,
    $Res Function(TransferPreviewState) then,
  ) = _$TransferPreviewStateCopyWithImpl<$Res, TransferPreviewState>;
}

/// @nodoc
class _$TransferPreviewStateCopyWithImpl<
  $Res,
  $Val extends TransferPreviewState
>
    implements $TransferPreviewStateCopyWith<$Res> {
  _$TransferPreviewStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransferPreviewState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$TransferPreviewInitialImplCopyWith<$Res> {
  factory _$$TransferPreviewInitialImplCopyWith(
    _$TransferPreviewInitialImpl value,
    $Res Function(_$TransferPreviewInitialImpl) then,
  ) = __$$TransferPreviewInitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$TransferPreviewInitialImplCopyWithImpl<$Res>
    extends
        _$TransferPreviewStateCopyWithImpl<$Res, _$TransferPreviewInitialImpl>
    implements _$$TransferPreviewInitialImplCopyWith<$Res> {
  __$$TransferPreviewInitialImplCopyWithImpl(
    _$TransferPreviewInitialImpl _value,
    $Res Function(_$TransferPreviewInitialImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferPreviewState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$TransferPreviewInitialImpl
    with DiagnosticableTreeMixin
    implements TransferPreviewInitial {
  const _$TransferPreviewInitialImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferPreviewState.initial()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TransferPreviewState.initial'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferPreviewInitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(TransferPreviewResponse preview) loaded,
    required TResult Function(TransferPreviewResponse preview) confirmed,
    required TResult Function(String message, _PreviewRequest? lastRequest)
    error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(TransferPreviewResponse preview)? loaded,
    TResult? Function(TransferPreviewResponse preview)? confirmed,
    TResult? Function(String message, _PreviewRequest? lastRequest)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(TransferPreviewResponse preview)? loaded,
    TResult Function(TransferPreviewResponse preview)? confirmed,
    TResult Function(String message, _PreviewRequest? lastRequest)? error,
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
    required TResult Function(TransferPreviewInitial value) initial,
    required TResult Function(TransferPreviewLoading value) loading,
    required TResult Function(TransferPreviewLoaded value) loaded,
    required TResult Function(TransferPreviewConfirmed value) confirmed,
    required TResult Function(TransferPreviewError value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TransferPreviewInitial value)? initial,
    TResult? Function(TransferPreviewLoading value)? loading,
    TResult? Function(TransferPreviewLoaded value)? loaded,
    TResult? Function(TransferPreviewConfirmed value)? confirmed,
    TResult? Function(TransferPreviewError value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TransferPreviewInitial value)? initial,
    TResult Function(TransferPreviewLoading value)? loading,
    TResult Function(TransferPreviewLoaded value)? loaded,
    TResult Function(TransferPreviewConfirmed value)? confirmed,
    TResult Function(TransferPreviewError value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class TransferPreviewInitial implements TransferPreviewState {
  const factory TransferPreviewInitial() = _$TransferPreviewInitialImpl;
}

/// @nodoc
abstract class _$$TransferPreviewLoadingImplCopyWith<$Res> {
  factory _$$TransferPreviewLoadingImplCopyWith(
    _$TransferPreviewLoadingImpl value,
    $Res Function(_$TransferPreviewLoadingImpl) then,
  ) = __$$TransferPreviewLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$TransferPreviewLoadingImplCopyWithImpl<$Res>
    extends
        _$TransferPreviewStateCopyWithImpl<$Res, _$TransferPreviewLoadingImpl>
    implements _$$TransferPreviewLoadingImplCopyWith<$Res> {
  __$$TransferPreviewLoadingImplCopyWithImpl(
    _$TransferPreviewLoadingImpl _value,
    $Res Function(_$TransferPreviewLoadingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferPreviewState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$TransferPreviewLoadingImpl
    with DiagnosticableTreeMixin
    implements TransferPreviewLoading {
  const _$TransferPreviewLoadingImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferPreviewState.loading()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TransferPreviewState.loading'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferPreviewLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(TransferPreviewResponse preview) loaded,
    required TResult Function(TransferPreviewResponse preview) confirmed,
    required TResult Function(String message, _PreviewRequest? lastRequest)
    error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(TransferPreviewResponse preview)? loaded,
    TResult? Function(TransferPreviewResponse preview)? confirmed,
    TResult? Function(String message, _PreviewRequest? lastRequest)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(TransferPreviewResponse preview)? loaded,
    TResult Function(TransferPreviewResponse preview)? confirmed,
    TResult Function(String message, _PreviewRequest? lastRequest)? error,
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
    required TResult Function(TransferPreviewInitial value) initial,
    required TResult Function(TransferPreviewLoading value) loading,
    required TResult Function(TransferPreviewLoaded value) loaded,
    required TResult Function(TransferPreviewConfirmed value) confirmed,
    required TResult Function(TransferPreviewError value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TransferPreviewInitial value)? initial,
    TResult? Function(TransferPreviewLoading value)? loading,
    TResult? Function(TransferPreviewLoaded value)? loaded,
    TResult? Function(TransferPreviewConfirmed value)? confirmed,
    TResult? Function(TransferPreviewError value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TransferPreviewInitial value)? initial,
    TResult Function(TransferPreviewLoading value)? loading,
    TResult Function(TransferPreviewLoaded value)? loaded,
    TResult Function(TransferPreviewConfirmed value)? confirmed,
    TResult Function(TransferPreviewError value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class TransferPreviewLoading implements TransferPreviewState {
  const factory TransferPreviewLoading() = _$TransferPreviewLoadingImpl;
}

/// @nodoc
abstract class _$$TransferPreviewLoadedImplCopyWith<$Res> {
  factory _$$TransferPreviewLoadedImplCopyWith(
    _$TransferPreviewLoadedImpl value,
    $Res Function(_$TransferPreviewLoadedImpl) then,
  ) = __$$TransferPreviewLoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({TransferPreviewResponse preview});

  $TransferPreviewResponseCopyWith<$Res> get preview;
}

/// @nodoc
class __$$TransferPreviewLoadedImplCopyWithImpl<$Res>
    extends
        _$TransferPreviewStateCopyWithImpl<$Res, _$TransferPreviewLoadedImpl>
    implements _$$TransferPreviewLoadedImplCopyWith<$Res> {
  __$$TransferPreviewLoadedImplCopyWithImpl(
    _$TransferPreviewLoadedImpl _value,
    $Res Function(_$TransferPreviewLoadedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferPreviewState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? preview = null}) {
    return _then(
      _$TransferPreviewLoadedImpl(
        preview: null == preview
            ? _value.preview
            : preview // ignore: cast_nullable_to_non_nullable
                  as TransferPreviewResponse,
      ),
    );
  }

  /// Create a copy of TransferPreviewState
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

class _$TransferPreviewLoadedImpl
    with DiagnosticableTreeMixin
    implements TransferPreviewLoaded {
  const _$TransferPreviewLoadedImpl({required this.preview});

  @override
  final TransferPreviewResponse preview;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferPreviewState.loaded(preview: $preview)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TransferPreviewState.loaded'))
      ..add(DiagnosticsProperty('preview', preview));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferPreviewLoadedImpl &&
            (identical(other.preview, preview) || other.preview == preview));
  }

  @override
  int get hashCode => Object.hash(runtimeType, preview);

  /// Create a copy of TransferPreviewState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransferPreviewLoadedImplCopyWith<_$TransferPreviewLoadedImpl>
  get copyWith =>
      __$$TransferPreviewLoadedImplCopyWithImpl<_$TransferPreviewLoadedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(TransferPreviewResponse preview) loaded,
    required TResult Function(TransferPreviewResponse preview) confirmed,
    required TResult Function(String message, _PreviewRequest? lastRequest)
    error,
  }) {
    return loaded(preview);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(TransferPreviewResponse preview)? loaded,
    TResult? Function(TransferPreviewResponse preview)? confirmed,
    TResult? Function(String message, _PreviewRequest? lastRequest)? error,
  }) {
    return loaded?.call(preview);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(TransferPreviewResponse preview)? loaded,
    TResult Function(TransferPreviewResponse preview)? confirmed,
    TResult Function(String message, _PreviewRequest? lastRequest)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(preview);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TransferPreviewInitial value) initial,
    required TResult Function(TransferPreviewLoading value) loading,
    required TResult Function(TransferPreviewLoaded value) loaded,
    required TResult Function(TransferPreviewConfirmed value) confirmed,
    required TResult Function(TransferPreviewError value) error,
  }) {
    return loaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TransferPreviewInitial value)? initial,
    TResult? Function(TransferPreviewLoading value)? loading,
    TResult? Function(TransferPreviewLoaded value)? loaded,
    TResult? Function(TransferPreviewConfirmed value)? confirmed,
    TResult? Function(TransferPreviewError value)? error,
  }) {
    return loaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TransferPreviewInitial value)? initial,
    TResult Function(TransferPreviewLoading value)? loading,
    TResult Function(TransferPreviewLoaded value)? loaded,
    TResult Function(TransferPreviewConfirmed value)? confirmed,
    TResult Function(TransferPreviewError value)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(this);
    }
    return orElse();
  }
}

abstract class TransferPreviewLoaded implements TransferPreviewState {
  const factory TransferPreviewLoaded({
    required final TransferPreviewResponse preview,
  }) = _$TransferPreviewLoadedImpl;

  TransferPreviewResponse get preview;

  /// Create a copy of TransferPreviewState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransferPreviewLoadedImplCopyWith<_$TransferPreviewLoadedImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TransferPreviewConfirmedImplCopyWith<$Res> {
  factory _$$TransferPreviewConfirmedImplCopyWith(
    _$TransferPreviewConfirmedImpl value,
    $Res Function(_$TransferPreviewConfirmedImpl) then,
  ) = __$$TransferPreviewConfirmedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({TransferPreviewResponse preview});

  $TransferPreviewResponseCopyWith<$Res> get preview;
}

/// @nodoc
class __$$TransferPreviewConfirmedImplCopyWithImpl<$Res>
    extends
        _$TransferPreviewStateCopyWithImpl<$Res, _$TransferPreviewConfirmedImpl>
    implements _$$TransferPreviewConfirmedImplCopyWith<$Res> {
  __$$TransferPreviewConfirmedImplCopyWithImpl(
    _$TransferPreviewConfirmedImpl _value,
    $Res Function(_$TransferPreviewConfirmedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferPreviewState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? preview = null}) {
    return _then(
      _$TransferPreviewConfirmedImpl(
        preview: null == preview
            ? _value.preview
            : preview // ignore: cast_nullable_to_non_nullable
                  as TransferPreviewResponse,
      ),
    );
  }

  /// Create a copy of TransferPreviewState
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

class _$TransferPreviewConfirmedImpl
    with DiagnosticableTreeMixin
    implements TransferPreviewConfirmed {
  const _$TransferPreviewConfirmedImpl({required this.preview});

  @override
  final TransferPreviewResponse preview;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferPreviewState.confirmed(preview: $preview)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TransferPreviewState.confirmed'))
      ..add(DiagnosticsProperty('preview', preview));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferPreviewConfirmedImpl &&
            (identical(other.preview, preview) || other.preview == preview));
  }

  @override
  int get hashCode => Object.hash(runtimeType, preview);

  /// Create a copy of TransferPreviewState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransferPreviewConfirmedImplCopyWith<_$TransferPreviewConfirmedImpl>
  get copyWith =>
      __$$TransferPreviewConfirmedImplCopyWithImpl<
        _$TransferPreviewConfirmedImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(TransferPreviewResponse preview) loaded,
    required TResult Function(TransferPreviewResponse preview) confirmed,
    required TResult Function(String message, _PreviewRequest? lastRequest)
    error,
  }) {
    return confirmed(preview);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(TransferPreviewResponse preview)? loaded,
    TResult? Function(TransferPreviewResponse preview)? confirmed,
    TResult? Function(String message, _PreviewRequest? lastRequest)? error,
  }) {
    return confirmed?.call(preview);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(TransferPreviewResponse preview)? loaded,
    TResult Function(TransferPreviewResponse preview)? confirmed,
    TResult Function(String message, _PreviewRequest? lastRequest)? error,
    required TResult orElse(),
  }) {
    if (confirmed != null) {
      return confirmed(preview);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TransferPreviewInitial value) initial,
    required TResult Function(TransferPreviewLoading value) loading,
    required TResult Function(TransferPreviewLoaded value) loaded,
    required TResult Function(TransferPreviewConfirmed value) confirmed,
    required TResult Function(TransferPreviewError value) error,
  }) {
    return confirmed(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TransferPreviewInitial value)? initial,
    TResult? Function(TransferPreviewLoading value)? loading,
    TResult? Function(TransferPreviewLoaded value)? loaded,
    TResult? Function(TransferPreviewConfirmed value)? confirmed,
    TResult? Function(TransferPreviewError value)? error,
  }) {
    return confirmed?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TransferPreviewInitial value)? initial,
    TResult Function(TransferPreviewLoading value)? loading,
    TResult Function(TransferPreviewLoaded value)? loaded,
    TResult Function(TransferPreviewConfirmed value)? confirmed,
    TResult Function(TransferPreviewError value)? error,
    required TResult orElse(),
  }) {
    if (confirmed != null) {
      return confirmed(this);
    }
    return orElse();
  }
}

abstract class TransferPreviewConfirmed implements TransferPreviewState {
  const factory TransferPreviewConfirmed({
    required final TransferPreviewResponse preview,
  }) = _$TransferPreviewConfirmedImpl;

  TransferPreviewResponse get preview;

  /// Create a copy of TransferPreviewState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransferPreviewConfirmedImplCopyWith<_$TransferPreviewConfirmedImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TransferPreviewErrorImplCopyWith<$Res> {
  factory _$$TransferPreviewErrorImplCopyWith(
    _$TransferPreviewErrorImpl value,
    $Res Function(_$TransferPreviewErrorImpl) then,
  ) = __$$TransferPreviewErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message, _PreviewRequest? lastRequest});
}

/// @nodoc
class __$$TransferPreviewErrorImplCopyWithImpl<$Res>
    extends _$TransferPreviewStateCopyWithImpl<$Res, _$TransferPreviewErrorImpl>
    implements _$$TransferPreviewErrorImplCopyWith<$Res> {
  __$$TransferPreviewErrorImplCopyWithImpl(
    _$TransferPreviewErrorImpl _value,
    $Res Function(_$TransferPreviewErrorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferPreviewState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null, Object? lastRequest = freezed}) {
    return _then(
      _$TransferPreviewErrorImpl(
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        lastRequest: freezed == lastRequest
            ? _value.lastRequest
            : lastRequest // ignore: cast_nullable_to_non_nullable
                  as _PreviewRequest?,
      ),
    );
  }
}

/// @nodoc

class _$TransferPreviewErrorImpl
    with DiagnosticableTreeMixin
    implements TransferPreviewError {
  const _$TransferPreviewErrorImpl({required this.message, this.lastRequest});

  @override
  final String message;
  @override
  final _PreviewRequest? lastRequest;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferPreviewState.error(message: $message, lastRequest: $lastRequest)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TransferPreviewState.error'))
      ..add(DiagnosticsProperty('message', message))
      ..add(DiagnosticsProperty('lastRequest', lastRequest));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferPreviewErrorImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.lastRequest, lastRequest) ||
                other.lastRequest == lastRequest));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, lastRequest);

  /// Create a copy of TransferPreviewState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransferPreviewErrorImplCopyWith<_$TransferPreviewErrorImpl>
  get copyWith =>
      __$$TransferPreviewErrorImplCopyWithImpl<_$TransferPreviewErrorImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(TransferPreviewResponse preview) loaded,
    required TResult Function(TransferPreviewResponse preview) confirmed,
    required TResult Function(String message, _PreviewRequest? lastRequest)
    error,
  }) {
    return error(message, lastRequest);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(TransferPreviewResponse preview)? loaded,
    TResult? Function(TransferPreviewResponse preview)? confirmed,
    TResult? Function(String message, _PreviewRequest? lastRequest)? error,
  }) {
    return error?.call(message, lastRequest);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(TransferPreviewResponse preview)? loaded,
    TResult Function(TransferPreviewResponse preview)? confirmed,
    TResult Function(String message, _PreviewRequest? lastRequest)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message, lastRequest);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TransferPreviewInitial value) initial,
    required TResult Function(TransferPreviewLoading value) loading,
    required TResult Function(TransferPreviewLoaded value) loaded,
    required TResult Function(TransferPreviewConfirmed value) confirmed,
    required TResult Function(TransferPreviewError value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TransferPreviewInitial value)? initial,
    TResult? Function(TransferPreviewLoading value)? loading,
    TResult? Function(TransferPreviewLoaded value)? loaded,
    TResult? Function(TransferPreviewConfirmed value)? confirmed,
    TResult? Function(TransferPreviewError value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TransferPreviewInitial value)? initial,
    TResult Function(TransferPreviewLoading value)? loading,
    TResult Function(TransferPreviewLoaded value)? loaded,
    TResult Function(TransferPreviewConfirmed value)? confirmed,
    TResult Function(TransferPreviewError value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class TransferPreviewError implements TransferPreviewState {
  const factory TransferPreviewError({
    required final String message,
    final _PreviewRequest? lastRequest,
  }) = _$TransferPreviewErrorImpl;

  String get message;
  _PreviewRequest? get lastRequest;

  /// Create a copy of TransferPreviewState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransferPreviewErrorImplCopyWith<_$TransferPreviewErrorImpl>
  get copyWith => throw _privateConstructorUsedError;
}
