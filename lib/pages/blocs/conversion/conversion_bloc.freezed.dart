// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'conversion_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$ConversionEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadCurrencies,
    required TResult Function(ConversionMode mode) convertAuto,
    required TResult Function(Currency currency) updateFromCurrency,
    required TResult Function(Currency currency) updateToCurrency,
    required TResult Function(double amount) updateSendAmount,
    required TResult Function(double amount) updateReceiveAmount,
    required TResult Function() reset,
    required TResult Function() loadExchangeRate,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadCurrencies,
    TResult? Function(ConversionMode mode)? convertAuto,
    TResult? Function(Currency currency)? updateFromCurrency,
    TResult? Function(Currency currency)? updateToCurrency,
    TResult? Function(double amount)? updateSendAmount,
    TResult? Function(double amount)? updateReceiveAmount,
    TResult? Function()? reset,
    TResult? Function()? loadExchangeRate,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadCurrencies,
    TResult Function(ConversionMode mode)? convertAuto,
    TResult Function(Currency currency)? updateFromCurrency,
    TResult Function(Currency currency)? updateToCurrency,
    TResult Function(double amount)? updateSendAmount,
    TResult Function(double amount)? updateReceiveAmount,
    TResult Function()? reset,
    TResult Function()? loadExchangeRate,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConversionLoadCurrencies value) loadCurrencies,
    required TResult Function(ConversionConvertAuto value) convertAuto,
    required TResult Function(ConversionUpdateFromCurrency value)
    updateFromCurrency,
    required TResult Function(ConversionUpdateToCurrency value)
    updateToCurrency,
    required TResult Function(ConversionUpdateSendAmount value)
    updateSendAmount,
    required TResult Function(ConversionUpdateReceiveAmount value)
    updateReceiveAmount,
    required TResult Function(ConversionReset value) reset,
    required TResult Function(ConversionLoadExchangeRate value)
    loadExchangeRate,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConversionLoadCurrencies value)? loadCurrencies,
    TResult? Function(ConversionConvertAuto value)? convertAuto,
    TResult? Function(ConversionUpdateFromCurrency value)? updateFromCurrency,
    TResult? Function(ConversionUpdateToCurrency value)? updateToCurrency,
    TResult? Function(ConversionUpdateSendAmount value)? updateSendAmount,
    TResult? Function(ConversionUpdateReceiveAmount value)? updateReceiveAmount,
    TResult? Function(ConversionReset value)? reset,
    TResult? Function(ConversionLoadExchangeRate value)? loadExchangeRate,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConversionLoadCurrencies value)? loadCurrencies,
    TResult Function(ConversionConvertAuto value)? convertAuto,
    TResult Function(ConversionUpdateFromCurrency value)? updateFromCurrency,
    TResult Function(ConversionUpdateToCurrency value)? updateToCurrency,
    TResult Function(ConversionUpdateSendAmount value)? updateSendAmount,
    TResult Function(ConversionUpdateReceiveAmount value)? updateReceiveAmount,
    TResult Function(ConversionReset value)? reset,
    TResult Function(ConversionLoadExchangeRate value)? loadExchangeRate,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ConversionEventCopyWith<$Res> {
  factory $ConversionEventCopyWith(
    ConversionEvent value,
    $Res Function(ConversionEvent) then,
  ) = _$ConversionEventCopyWithImpl<$Res, ConversionEvent>;
}

/// @nodoc
class _$ConversionEventCopyWithImpl<$Res, $Val extends ConversionEvent>
    implements $ConversionEventCopyWith<$Res> {
  _$ConversionEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ConversionEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$ConversionLoadCurrenciesImplCopyWith<$Res> {
  factory _$$ConversionLoadCurrenciesImplCopyWith(
    _$ConversionLoadCurrenciesImpl value,
    $Res Function(_$ConversionLoadCurrenciesImpl) then,
  ) = __$$ConversionLoadCurrenciesImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ConversionLoadCurrenciesImplCopyWithImpl<$Res>
    extends _$ConversionEventCopyWithImpl<$Res, _$ConversionLoadCurrenciesImpl>
    implements _$$ConversionLoadCurrenciesImplCopyWith<$Res> {
  __$$ConversionLoadCurrenciesImplCopyWithImpl(
    _$ConversionLoadCurrenciesImpl _value,
    $Res Function(_$ConversionLoadCurrenciesImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ConversionEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ConversionLoadCurrenciesImpl
    with DiagnosticableTreeMixin
    implements ConversionLoadCurrencies {
  const _$ConversionLoadCurrenciesImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ConversionEvent.loadCurrencies()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'ConversionEvent.loadCurrencies'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConversionLoadCurrenciesImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadCurrencies,
    required TResult Function(ConversionMode mode) convertAuto,
    required TResult Function(Currency currency) updateFromCurrency,
    required TResult Function(Currency currency) updateToCurrency,
    required TResult Function(double amount) updateSendAmount,
    required TResult Function(double amount) updateReceiveAmount,
    required TResult Function() reset,
    required TResult Function() loadExchangeRate,
  }) {
    return loadCurrencies();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadCurrencies,
    TResult? Function(ConversionMode mode)? convertAuto,
    TResult? Function(Currency currency)? updateFromCurrency,
    TResult? Function(Currency currency)? updateToCurrency,
    TResult? Function(double amount)? updateSendAmount,
    TResult? Function(double amount)? updateReceiveAmount,
    TResult? Function()? reset,
    TResult? Function()? loadExchangeRate,
  }) {
    return loadCurrencies?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadCurrencies,
    TResult Function(ConversionMode mode)? convertAuto,
    TResult Function(Currency currency)? updateFromCurrency,
    TResult Function(Currency currency)? updateToCurrency,
    TResult Function(double amount)? updateSendAmount,
    TResult Function(double amount)? updateReceiveAmount,
    TResult Function()? reset,
    TResult Function()? loadExchangeRate,
    required TResult orElse(),
  }) {
    if (loadCurrencies != null) {
      return loadCurrencies();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConversionLoadCurrencies value) loadCurrencies,
    required TResult Function(ConversionConvertAuto value) convertAuto,
    required TResult Function(ConversionUpdateFromCurrency value)
    updateFromCurrency,
    required TResult Function(ConversionUpdateToCurrency value)
    updateToCurrency,
    required TResult Function(ConversionUpdateSendAmount value)
    updateSendAmount,
    required TResult Function(ConversionUpdateReceiveAmount value)
    updateReceiveAmount,
    required TResult Function(ConversionReset value) reset,
    required TResult Function(ConversionLoadExchangeRate value)
    loadExchangeRate,
  }) {
    return loadCurrencies(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConversionLoadCurrencies value)? loadCurrencies,
    TResult? Function(ConversionConvertAuto value)? convertAuto,
    TResult? Function(ConversionUpdateFromCurrency value)? updateFromCurrency,
    TResult? Function(ConversionUpdateToCurrency value)? updateToCurrency,
    TResult? Function(ConversionUpdateSendAmount value)? updateSendAmount,
    TResult? Function(ConversionUpdateReceiveAmount value)? updateReceiveAmount,
    TResult? Function(ConversionReset value)? reset,
    TResult? Function(ConversionLoadExchangeRate value)? loadExchangeRate,
  }) {
    return loadCurrencies?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConversionLoadCurrencies value)? loadCurrencies,
    TResult Function(ConversionConvertAuto value)? convertAuto,
    TResult Function(ConversionUpdateFromCurrency value)? updateFromCurrency,
    TResult Function(ConversionUpdateToCurrency value)? updateToCurrency,
    TResult Function(ConversionUpdateSendAmount value)? updateSendAmount,
    TResult Function(ConversionUpdateReceiveAmount value)? updateReceiveAmount,
    TResult Function(ConversionReset value)? reset,
    TResult Function(ConversionLoadExchangeRate value)? loadExchangeRate,
    required TResult orElse(),
  }) {
    if (loadCurrencies != null) {
      return loadCurrencies(this);
    }
    return orElse();
  }
}

abstract class ConversionLoadCurrencies implements ConversionEvent {
  const factory ConversionLoadCurrencies() = _$ConversionLoadCurrenciesImpl;
}

/// @nodoc
abstract class _$$ConversionConvertAutoImplCopyWith<$Res> {
  factory _$$ConversionConvertAutoImplCopyWith(
    _$ConversionConvertAutoImpl value,
    $Res Function(_$ConversionConvertAutoImpl) then,
  ) = __$$ConversionConvertAutoImplCopyWithImpl<$Res>;
  @useResult
  $Res call({ConversionMode mode});
}

/// @nodoc
class __$$ConversionConvertAutoImplCopyWithImpl<$Res>
    extends _$ConversionEventCopyWithImpl<$Res, _$ConversionConvertAutoImpl>
    implements _$$ConversionConvertAutoImplCopyWith<$Res> {
  __$$ConversionConvertAutoImplCopyWithImpl(
    _$ConversionConvertAutoImpl _value,
    $Res Function(_$ConversionConvertAutoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ConversionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? mode = null}) {
    return _then(
      _$ConversionConvertAutoImpl(
        mode: null == mode
            ? _value.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as ConversionMode,
      ),
    );
  }
}

/// @nodoc

class _$ConversionConvertAutoImpl
    with DiagnosticableTreeMixin
    implements ConversionConvertAuto {
  const _$ConversionConvertAutoImpl({required this.mode});

  @override
  final ConversionMode mode;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ConversionEvent.convertAuto(mode: $mode)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'ConversionEvent.convertAuto'))
      ..add(DiagnosticsProperty('mode', mode));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConversionConvertAutoImpl &&
            (identical(other.mode, mode) || other.mode == mode));
  }

  @override
  int get hashCode => Object.hash(runtimeType, mode);

  /// Create a copy of ConversionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ConversionConvertAutoImplCopyWith<_$ConversionConvertAutoImpl>
  get copyWith =>
      __$$ConversionConvertAutoImplCopyWithImpl<_$ConversionConvertAutoImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadCurrencies,
    required TResult Function(ConversionMode mode) convertAuto,
    required TResult Function(Currency currency) updateFromCurrency,
    required TResult Function(Currency currency) updateToCurrency,
    required TResult Function(double amount) updateSendAmount,
    required TResult Function(double amount) updateReceiveAmount,
    required TResult Function() reset,
    required TResult Function() loadExchangeRate,
  }) {
    return convertAuto(mode);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadCurrencies,
    TResult? Function(ConversionMode mode)? convertAuto,
    TResult? Function(Currency currency)? updateFromCurrency,
    TResult? Function(Currency currency)? updateToCurrency,
    TResult? Function(double amount)? updateSendAmount,
    TResult? Function(double amount)? updateReceiveAmount,
    TResult? Function()? reset,
    TResult? Function()? loadExchangeRate,
  }) {
    return convertAuto?.call(mode);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadCurrencies,
    TResult Function(ConversionMode mode)? convertAuto,
    TResult Function(Currency currency)? updateFromCurrency,
    TResult Function(Currency currency)? updateToCurrency,
    TResult Function(double amount)? updateSendAmount,
    TResult Function(double amount)? updateReceiveAmount,
    TResult Function()? reset,
    TResult Function()? loadExchangeRate,
    required TResult orElse(),
  }) {
    if (convertAuto != null) {
      return convertAuto(mode);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConversionLoadCurrencies value) loadCurrencies,
    required TResult Function(ConversionConvertAuto value) convertAuto,
    required TResult Function(ConversionUpdateFromCurrency value)
    updateFromCurrency,
    required TResult Function(ConversionUpdateToCurrency value)
    updateToCurrency,
    required TResult Function(ConversionUpdateSendAmount value)
    updateSendAmount,
    required TResult Function(ConversionUpdateReceiveAmount value)
    updateReceiveAmount,
    required TResult Function(ConversionReset value) reset,
    required TResult Function(ConversionLoadExchangeRate value)
    loadExchangeRate,
  }) {
    return convertAuto(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConversionLoadCurrencies value)? loadCurrencies,
    TResult? Function(ConversionConvertAuto value)? convertAuto,
    TResult? Function(ConversionUpdateFromCurrency value)? updateFromCurrency,
    TResult? Function(ConversionUpdateToCurrency value)? updateToCurrency,
    TResult? Function(ConversionUpdateSendAmount value)? updateSendAmount,
    TResult? Function(ConversionUpdateReceiveAmount value)? updateReceiveAmount,
    TResult? Function(ConversionReset value)? reset,
    TResult? Function(ConversionLoadExchangeRate value)? loadExchangeRate,
  }) {
    return convertAuto?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConversionLoadCurrencies value)? loadCurrencies,
    TResult Function(ConversionConvertAuto value)? convertAuto,
    TResult Function(ConversionUpdateFromCurrency value)? updateFromCurrency,
    TResult Function(ConversionUpdateToCurrency value)? updateToCurrency,
    TResult Function(ConversionUpdateSendAmount value)? updateSendAmount,
    TResult Function(ConversionUpdateReceiveAmount value)? updateReceiveAmount,
    TResult Function(ConversionReset value)? reset,
    TResult Function(ConversionLoadExchangeRate value)? loadExchangeRate,
    required TResult orElse(),
  }) {
    if (convertAuto != null) {
      return convertAuto(this);
    }
    return orElse();
  }
}

abstract class ConversionConvertAuto implements ConversionEvent {
  const factory ConversionConvertAuto({required final ConversionMode mode}) =
      _$ConversionConvertAutoImpl;

  ConversionMode get mode;

  /// Create a copy of ConversionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ConversionConvertAutoImplCopyWith<_$ConversionConvertAutoImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ConversionUpdateFromCurrencyImplCopyWith<$Res> {
  factory _$$ConversionUpdateFromCurrencyImplCopyWith(
    _$ConversionUpdateFromCurrencyImpl value,
    $Res Function(_$ConversionUpdateFromCurrencyImpl) then,
  ) = __$$ConversionUpdateFromCurrencyImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Currency currency});

  $CurrencyCopyWith<$Res> get currency;
}

/// @nodoc
class __$$ConversionUpdateFromCurrencyImplCopyWithImpl<$Res>
    extends
        _$ConversionEventCopyWithImpl<$Res, _$ConversionUpdateFromCurrencyImpl>
    implements _$$ConversionUpdateFromCurrencyImplCopyWith<$Res> {
  __$$ConversionUpdateFromCurrencyImplCopyWithImpl(
    _$ConversionUpdateFromCurrencyImpl _value,
    $Res Function(_$ConversionUpdateFromCurrencyImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ConversionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? currency = null}) {
    return _then(
      _$ConversionUpdateFromCurrencyImpl(
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as Currency,
      ),
    );
  }

  /// Create a copy of ConversionEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CurrencyCopyWith<$Res> get currency {
    return $CurrencyCopyWith<$Res>(_value.currency, (value) {
      return _then(_value.copyWith(currency: value));
    });
  }
}

/// @nodoc

class _$ConversionUpdateFromCurrencyImpl
    with DiagnosticableTreeMixin
    implements ConversionUpdateFromCurrency {
  const _$ConversionUpdateFromCurrencyImpl({required this.currency});

  @override
  final Currency currency;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ConversionEvent.updateFromCurrency(currency: $currency)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'ConversionEvent.updateFromCurrency'))
      ..add(DiagnosticsProperty('currency', currency));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConversionUpdateFromCurrencyImpl &&
            (identical(other.currency, currency) ||
                other.currency == currency));
  }

  @override
  int get hashCode => Object.hash(runtimeType, currency);

  /// Create a copy of ConversionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ConversionUpdateFromCurrencyImplCopyWith<
    _$ConversionUpdateFromCurrencyImpl
  >
  get copyWith =>
      __$$ConversionUpdateFromCurrencyImplCopyWithImpl<
        _$ConversionUpdateFromCurrencyImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadCurrencies,
    required TResult Function(ConversionMode mode) convertAuto,
    required TResult Function(Currency currency) updateFromCurrency,
    required TResult Function(Currency currency) updateToCurrency,
    required TResult Function(double amount) updateSendAmount,
    required TResult Function(double amount) updateReceiveAmount,
    required TResult Function() reset,
    required TResult Function() loadExchangeRate,
  }) {
    return updateFromCurrency(currency);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadCurrencies,
    TResult? Function(ConversionMode mode)? convertAuto,
    TResult? Function(Currency currency)? updateFromCurrency,
    TResult? Function(Currency currency)? updateToCurrency,
    TResult? Function(double amount)? updateSendAmount,
    TResult? Function(double amount)? updateReceiveAmount,
    TResult? Function()? reset,
    TResult? Function()? loadExchangeRate,
  }) {
    return updateFromCurrency?.call(currency);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadCurrencies,
    TResult Function(ConversionMode mode)? convertAuto,
    TResult Function(Currency currency)? updateFromCurrency,
    TResult Function(Currency currency)? updateToCurrency,
    TResult Function(double amount)? updateSendAmount,
    TResult Function(double amount)? updateReceiveAmount,
    TResult Function()? reset,
    TResult Function()? loadExchangeRate,
    required TResult orElse(),
  }) {
    if (updateFromCurrency != null) {
      return updateFromCurrency(currency);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConversionLoadCurrencies value) loadCurrencies,
    required TResult Function(ConversionConvertAuto value) convertAuto,
    required TResult Function(ConversionUpdateFromCurrency value)
    updateFromCurrency,
    required TResult Function(ConversionUpdateToCurrency value)
    updateToCurrency,
    required TResult Function(ConversionUpdateSendAmount value)
    updateSendAmount,
    required TResult Function(ConversionUpdateReceiveAmount value)
    updateReceiveAmount,
    required TResult Function(ConversionReset value) reset,
    required TResult Function(ConversionLoadExchangeRate value)
    loadExchangeRate,
  }) {
    return updateFromCurrency(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConversionLoadCurrencies value)? loadCurrencies,
    TResult? Function(ConversionConvertAuto value)? convertAuto,
    TResult? Function(ConversionUpdateFromCurrency value)? updateFromCurrency,
    TResult? Function(ConversionUpdateToCurrency value)? updateToCurrency,
    TResult? Function(ConversionUpdateSendAmount value)? updateSendAmount,
    TResult? Function(ConversionUpdateReceiveAmount value)? updateReceiveAmount,
    TResult? Function(ConversionReset value)? reset,
    TResult? Function(ConversionLoadExchangeRate value)? loadExchangeRate,
  }) {
    return updateFromCurrency?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConversionLoadCurrencies value)? loadCurrencies,
    TResult Function(ConversionConvertAuto value)? convertAuto,
    TResult Function(ConversionUpdateFromCurrency value)? updateFromCurrency,
    TResult Function(ConversionUpdateToCurrency value)? updateToCurrency,
    TResult Function(ConversionUpdateSendAmount value)? updateSendAmount,
    TResult Function(ConversionUpdateReceiveAmount value)? updateReceiveAmount,
    TResult Function(ConversionReset value)? reset,
    TResult Function(ConversionLoadExchangeRate value)? loadExchangeRate,
    required TResult orElse(),
  }) {
    if (updateFromCurrency != null) {
      return updateFromCurrency(this);
    }
    return orElse();
  }
}

abstract class ConversionUpdateFromCurrency implements ConversionEvent {
  const factory ConversionUpdateFromCurrency({
    required final Currency currency,
  }) = _$ConversionUpdateFromCurrencyImpl;

  Currency get currency;

  /// Create a copy of ConversionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ConversionUpdateFromCurrencyImplCopyWith<
    _$ConversionUpdateFromCurrencyImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ConversionUpdateToCurrencyImplCopyWith<$Res> {
  factory _$$ConversionUpdateToCurrencyImplCopyWith(
    _$ConversionUpdateToCurrencyImpl value,
    $Res Function(_$ConversionUpdateToCurrencyImpl) then,
  ) = __$$ConversionUpdateToCurrencyImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Currency currency});

  $CurrencyCopyWith<$Res> get currency;
}

/// @nodoc
class __$$ConversionUpdateToCurrencyImplCopyWithImpl<$Res>
    extends
        _$ConversionEventCopyWithImpl<$Res, _$ConversionUpdateToCurrencyImpl>
    implements _$$ConversionUpdateToCurrencyImplCopyWith<$Res> {
  __$$ConversionUpdateToCurrencyImplCopyWithImpl(
    _$ConversionUpdateToCurrencyImpl _value,
    $Res Function(_$ConversionUpdateToCurrencyImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ConversionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? currency = null}) {
    return _then(
      _$ConversionUpdateToCurrencyImpl(
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as Currency,
      ),
    );
  }

  /// Create a copy of ConversionEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CurrencyCopyWith<$Res> get currency {
    return $CurrencyCopyWith<$Res>(_value.currency, (value) {
      return _then(_value.copyWith(currency: value));
    });
  }
}

/// @nodoc

class _$ConversionUpdateToCurrencyImpl
    with DiagnosticableTreeMixin
    implements ConversionUpdateToCurrency {
  const _$ConversionUpdateToCurrencyImpl({required this.currency});

  @override
  final Currency currency;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ConversionEvent.updateToCurrency(currency: $currency)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'ConversionEvent.updateToCurrency'))
      ..add(DiagnosticsProperty('currency', currency));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConversionUpdateToCurrencyImpl &&
            (identical(other.currency, currency) ||
                other.currency == currency));
  }

  @override
  int get hashCode => Object.hash(runtimeType, currency);

  /// Create a copy of ConversionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ConversionUpdateToCurrencyImplCopyWith<_$ConversionUpdateToCurrencyImpl>
  get copyWith =>
      __$$ConversionUpdateToCurrencyImplCopyWithImpl<
        _$ConversionUpdateToCurrencyImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadCurrencies,
    required TResult Function(ConversionMode mode) convertAuto,
    required TResult Function(Currency currency) updateFromCurrency,
    required TResult Function(Currency currency) updateToCurrency,
    required TResult Function(double amount) updateSendAmount,
    required TResult Function(double amount) updateReceiveAmount,
    required TResult Function() reset,
    required TResult Function() loadExchangeRate,
  }) {
    return updateToCurrency(currency);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadCurrencies,
    TResult? Function(ConversionMode mode)? convertAuto,
    TResult? Function(Currency currency)? updateFromCurrency,
    TResult? Function(Currency currency)? updateToCurrency,
    TResult? Function(double amount)? updateSendAmount,
    TResult? Function(double amount)? updateReceiveAmount,
    TResult? Function()? reset,
    TResult? Function()? loadExchangeRate,
  }) {
    return updateToCurrency?.call(currency);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadCurrencies,
    TResult Function(ConversionMode mode)? convertAuto,
    TResult Function(Currency currency)? updateFromCurrency,
    TResult Function(Currency currency)? updateToCurrency,
    TResult Function(double amount)? updateSendAmount,
    TResult Function(double amount)? updateReceiveAmount,
    TResult Function()? reset,
    TResult Function()? loadExchangeRate,
    required TResult orElse(),
  }) {
    if (updateToCurrency != null) {
      return updateToCurrency(currency);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConversionLoadCurrencies value) loadCurrencies,
    required TResult Function(ConversionConvertAuto value) convertAuto,
    required TResult Function(ConversionUpdateFromCurrency value)
    updateFromCurrency,
    required TResult Function(ConversionUpdateToCurrency value)
    updateToCurrency,
    required TResult Function(ConversionUpdateSendAmount value)
    updateSendAmount,
    required TResult Function(ConversionUpdateReceiveAmount value)
    updateReceiveAmount,
    required TResult Function(ConversionReset value) reset,
    required TResult Function(ConversionLoadExchangeRate value)
    loadExchangeRate,
  }) {
    return updateToCurrency(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConversionLoadCurrencies value)? loadCurrencies,
    TResult? Function(ConversionConvertAuto value)? convertAuto,
    TResult? Function(ConversionUpdateFromCurrency value)? updateFromCurrency,
    TResult? Function(ConversionUpdateToCurrency value)? updateToCurrency,
    TResult? Function(ConversionUpdateSendAmount value)? updateSendAmount,
    TResult? Function(ConversionUpdateReceiveAmount value)? updateReceiveAmount,
    TResult? Function(ConversionReset value)? reset,
    TResult? Function(ConversionLoadExchangeRate value)? loadExchangeRate,
  }) {
    return updateToCurrency?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConversionLoadCurrencies value)? loadCurrencies,
    TResult Function(ConversionConvertAuto value)? convertAuto,
    TResult Function(ConversionUpdateFromCurrency value)? updateFromCurrency,
    TResult Function(ConversionUpdateToCurrency value)? updateToCurrency,
    TResult Function(ConversionUpdateSendAmount value)? updateSendAmount,
    TResult Function(ConversionUpdateReceiveAmount value)? updateReceiveAmount,
    TResult Function(ConversionReset value)? reset,
    TResult Function(ConversionLoadExchangeRate value)? loadExchangeRate,
    required TResult orElse(),
  }) {
    if (updateToCurrency != null) {
      return updateToCurrency(this);
    }
    return orElse();
  }
}

abstract class ConversionUpdateToCurrency implements ConversionEvent {
  const factory ConversionUpdateToCurrency({required final Currency currency}) =
      _$ConversionUpdateToCurrencyImpl;

  Currency get currency;

  /// Create a copy of ConversionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ConversionUpdateToCurrencyImplCopyWith<_$ConversionUpdateToCurrencyImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ConversionUpdateSendAmountImplCopyWith<$Res> {
  factory _$$ConversionUpdateSendAmountImplCopyWith(
    _$ConversionUpdateSendAmountImpl value,
    $Res Function(_$ConversionUpdateSendAmountImpl) then,
  ) = __$$ConversionUpdateSendAmountImplCopyWithImpl<$Res>;
  @useResult
  $Res call({double amount});
}

/// @nodoc
class __$$ConversionUpdateSendAmountImplCopyWithImpl<$Res>
    extends
        _$ConversionEventCopyWithImpl<$Res, _$ConversionUpdateSendAmountImpl>
    implements _$$ConversionUpdateSendAmountImplCopyWith<$Res> {
  __$$ConversionUpdateSendAmountImplCopyWithImpl(
    _$ConversionUpdateSendAmountImpl _value,
    $Res Function(_$ConversionUpdateSendAmountImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ConversionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? amount = null}) {
    return _then(
      _$ConversionUpdateSendAmountImpl(
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc

class _$ConversionUpdateSendAmountImpl
    with DiagnosticableTreeMixin
    implements ConversionUpdateSendAmount {
  const _$ConversionUpdateSendAmountImpl({required this.amount});

  @override
  final double amount;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ConversionEvent.updateSendAmount(amount: $amount)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'ConversionEvent.updateSendAmount'))
      ..add(DiagnosticsProperty('amount', amount));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConversionUpdateSendAmountImpl &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @override
  int get hashCode => Object.hash(runtimeType, amount);

  /// Create a copy of ConversionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ConversionUpdateSendAmountImplCopyWith<_$ConversionUpdateSendAmountImpl>
  get copyWith =>
      __$$ConversionUpdateSendAmountImplCopyWithImpl<
        _$ConversionUpdateSendAmountImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadCurrencies,
    required TResult Function(ConversionMode mode) convertAuto,
    required TResult Function(Currency currency) updateFromCurrency,
    required TResult Function(Currency currency) updateToCurrency,
    required TResult Function(double amount) updateSendAmount,
    required TResult Function(double amount) updateReceiveAmount,
    required TResult Function() reset,
    required TResult Function() loadExchangeRate,
  }) {
    return updateSendAmount(amount);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadCurrencies,
    TResult? Function(ConversionMode mode)? convertAuto,
    TResult? Function(Currency currency)? updateFromCurrency,
    TResult? Function(Currency currency)? updateToCurrency,
    TResult? Function(double amount)? updateSendAmount,
    TResult? Function(double amount)? updateReceiveAmount,
    TResult? Function()? reset,
    TResult? Function()? loadExchangeRate,
  }) {
    return updateSendAmount?.call(amount);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadCurrencies,
    TResult Function(ConversionMode mode)? convertAuto,
    TResult Function(Currency currency)? updateFromCurrency,
    TResult Function(Currency currency)? updateToCurrency,
    TResult Function(double amount)? updateSendAmount,
    TResult Function(double amount)? updateReceiveAmount,
    TResult Function()? reset,
    TResult Function()? loadExchangeRate,
    required TResult orElse(),
  }) {
    if (updateSendAmount != null) {
      return updateSendAmount(amount);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConversionLoadCurrencies value) loadCurrencies,
    required TResult Function(ConversionConvertAuto value) convertAuto,
    required TResult Function(ConversionUpdateFromCurrency value)
    updateFromCurrency,
    required TResult Function(ConversionUpdateToCurrency value)
    updateToCurrency,
    required TResult Function(ConversionUpdateSendAmount value)
    updateSendAmount,
    required TResult Function(ConversionUpdateReceiveAmount value)
    updateReceiveAmount,
    required TResult Function(ConversionReset value) reset,
    required TResult Function(ConversionLoadExchangeRate value)
    loadExchangeRate,
  }) {
    return updateSendAmount(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConversionLoadCurrencies value)? loadCurrencies,
    TResult? Function(ConversionConvertAuto value)? convertAuto,
    TResult? Function(ConversionUpdateFromCurrency value)? updateFromCurrency,
    TResult? Function(ConversionUpdateToCurrency value)? updateToCurrency,
    TResult? Function(ConversionUpdateSendAmount value)? updateSendAmount,
    TResult? Function(ConversionUpdateReceiveAmount value)? updateReceiveAmount,
    TResult? Function(ConversionReset value)? reset,
    TResult? Function(ConversionLoadExchangeRate value)? loadExchangeRate,
  }) {
    return updateSendAmount?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConversionLoadCurrencies value)? loadCurrencies,
    TResult Function(ConversionConvertAuto value)? convertAuto,
    TResult Function(ConversionUpdateFromCurrency value)? updateFromCurrency,
    TResult Function(ConversionUpdateToCurrency value)? updateToCurrency,
    TResult Function(ConversionUpdateSendAmount value)? updateSendAmount,
    TResult Function(ConversionUpdateReceiveAmount value)? updateReceiveAmount,
    TResult Function(ConversionReset value)? reset,
    TResult Function(ConversionLoadExchangeRate value)? loadExchangeRate,
    required TResult orElse(),
  }) {
    if (updateSendAmount != null) {
      return updateSendAmount(this);
    }
    return orElse();
  }
}

abstract class ConversionUpdateSendAmount implements ConversionEvent {
  const factory ConversionUpdateSendAmount({required final double amount}) =
      _$ConversionUpdateSendAmountImpl;

  double get amount;

  /// Create a copy of ConversionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ConversionUpdateSendAmountImplCopyWith<_$ConversionUpdateSendAmountImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ConversionUpdateReceiveAmountImplCopyWith<$Res> {
  factory _$$ConversionUpdateReceiveAmountImplCopyWith(
    _$ConversionUpdateReceiveAmountImpl value,
    $Res Function(_$ConversionUpdateReceiveAmountImpl) then,
  ) = __$$ConversionUpdateReceiveAmountImplCopyWithImpl<$Res>;
  @useResult
  $Res call({double amount});
}

/// @nodoc
class __$$ConversionUpdateReceiveAmountImplCopyWithImpl<$Res>
    extends
        _$ConversionEventCopyWithImpl<$Res, _$ConversionUpdateReceiveAmountImpl>
    implements _$$ConversionUpdateReceiveAmountImplCopyWith<$Res> {
  __$$ConversionUpdateReceiveAmountImplCopyWithImpl(
    _$ConversionUpdateReceiveAmountImpl _value,
    $Res Function(_$ConversionUpdateReceiveAmountImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ConversionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? amount = null}) {
    return _then(
      _$ConversionUpdateReceiveAmountImpl(
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc

class _$ConversionUpdateReceiveAmountImpl
    with DiagnosticableTreeMixin
    implements ConversionUpdateReceiveAmount {
  const _$ConversionUpdateReceiveAmountImpl({required this.amount});

  @override
  final double amount;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ConversionEvent.updateReceiveAmount(amount: $amount)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'ConversionEvent.updateReceiveAmount'))
      ..add(DiagnosticsProperty('amount', amount));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConversionUpdateReceiveAmountImpl &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @override
  int get hashCode => Object.hash(runtimeType, amount);

  /// Create a copy of ConversionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ConversionUpdateReceiveAmountImplCopyWith<
    _$ConversionUpdateReceiveAmountImpl
  >
  get copyWith =>
      __$$ConversionUpdateReceiveAmountImplCopyWithImpl<
        _$ConversionUpdateReceiveAmountImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadCurrencies,
    required TResult Function(ConversionMode mode) convertAuto,
    required TResult Function(Currency currency) updateFromCurrency,
    required TResult Function(Currency currency) updateToCurrency,
    required TResult Function(double amount) updateSendAmount,
    required TResult Function(double amount) updateReceiveAmount,
    required TResult Function() reset,
    required TResult Function() loadExchangeRate,
  }) {
    return updateReceiveAmount(amount);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadCurrencies,
    TResult? Function(ConversionMode mode)? convertAuto,
    TResult? Function(Currency currency)? updateFromCurrency,
    TResult? Function(Currency currency)? updateToCurrency,
    TResult? Function(double amount)? updateSendAmount,
    TResult? Function(double amount)? updateReceiveAmount,
    TResult? Function()? reset,
    TResult? Function()? loadExchangeRate,
  }) {
    return updateReceiveAmount?.call(amount);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadCurrencies,
    TResult Function(ConversionMode mode)? convertAuto,
    TResult Function(Currency currency)? updateFromCurrency,
    TResult Function(Currency currency)? updateToCurrency,
    TResult Function(double amount)? updateSendAmount,
    TResult Function(double amount)? updateReceiveAmount,
    TResult Function()? reset,
    TResult Function()? loadExchangeRate,
    required TResult orElse(),
  }) {
    if (updateReceiveAmount != null) {
      return updateReceiveAmount(amount);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConversionLoadCurrencies value) loadCurrencies,
    required TResult Function(ConversionConvertAuto value) convertAuto,
    required TResult Function(ConversionUpdateFromCurrency value)
    updateFromCurrency,
    required TResult Function(ConversionUpdateToCurrency value)
    updateToCurrency,
    required TResult Function(ConversionUpdateSendAmount value)
    updateSendAmount,
    required TResult Function(ConversionUpdateReceiveAmount value)
    updateReceiveAmount,
    required TResult Function(ConversionReset value) reset,
    required TResult Function(ConversionLoadExchangeRate value)
    loadExchangeRate,
  }) {
    return updateReceiveAmount(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConversionLoadCurrencies value)? loadCurrencies,
    TResult? Function(ConversionConvertAuto value)? convertAuto,
    TResult? Function(ConversionUpdateFromCurrency value)? updateFromCurrency,
    TResult? Function(ConversionUpdateToCurrency value)? updateToCurrency,
    TResult? Function(ConversionUpdateSendAmount value)? updateSendAmount,
    TResult? Function(ConversionUpdateReceiveAmount value)? updateReceiveAmount,
    TResult? Function(ConversionReset value)? reset,
    TResult? Function(ConversionLoadExchangeRate value)? loadExchangeRate,
  }) {
    return updateReceiveAmount?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConversionLoadCurrencies value)? loadCurrencies,
    TResult Function(ConversionConvertAuto value)? convertAuto,
    TResult Function(ConversionUpdateFromCurrency value)? updateFromCurrency,
    TResult Function(ConversionUpdateToCurrency value)? updateToCurrency,
    TResult Function(ConversionUpdateSendAmount value)? updateSendAmount,
    TResult Function(ConversionUpdateReceiveAmount value)? updateReceiveAmount,
    TResult Function(ConversionReset value)? reset,
    TResult Function(ConversionLoadExchangeRate value)? loadExchangeRate,
    required TResult orElse(),
  }) {
    if (updateReceiveAmount != null) {
      return updateReceiveAmount(this);
    }
    return orElse();
  }
}

abstract class ConversionUpdateReceiveAmount implements ConversionEvent {
  const factory ConversionUpdateReceiveAmount({required final double amount}) =
      _$ConversionUpdateReceiveAmountImpl;

  double get amount;

  /// Create a copy of ConversionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ConversionUpdateReceiveAmountImplCopyWith<
    _$ConversionUpdateReceiveAmountImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ConversionResetImplCopyWith<$Res> {
  factory _$$ConversionResetImplCopyWith(
    _$ConversionResetImpl value,
    $Res Function(_$ConversionResetImpl) then,
  ) = __$$ConversionResetImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ConversionResetImplCopyWithImpl<$Res>
    extends _$ConversionEventCopyWithImpl<$Res, _$ConversionResetImpl>
    implements _$$ConversionResetImplCopyWith<$Res> {
  __$$ConversionResetImplCopyWithImpl(
    _$ConversionResetImpl _value,
    $Res Function(_$ConversionResetImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ConversionEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ConversionResetImpl
    with DiagnosticableTreeMixin
    implements ConversionReset {
  const _$ConversionResetImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ConversionEvent.reset()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(DiagnosticsProperty('type', 'ConversionEvent.reset'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ConversionResetImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadCurrencies,
    required TResult Function(ConversionMode mode) convertAuto,
    required TResult Function(Currency currency) updateFromCurrency,
    required TResult Function(Currency currency) updateToCurrency,
    required TResult Function(double amount) updateSendAmount,
    required TResult Function(double amount) updateReceiveAmount,
    required TResult Function() reset,
    required TResult Function() loadExchangeRate,
  }) {
    return reset();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadCurrencies,
    TResult? Function(ConversionMode mode)? convertAuto,
    TResult? Function(Currency currency)? updateFromCurrency,
    TResult? Function(Currency currency)? updateToCurrency,
    TResult? Function(double amount)? updateSendAmount,
    TResult? Function(double amount)? updateReceiveAmount,
    TResult? Function()? reset,
    TResult? Function()? loadExchangeRate,
  }) {
    return reset?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadCurrencies,
    TResult Function(ConversionMode mode)? convertAuto,
    TResult Function(Currency currency)? updateFromCurrency,
    TResult Function(Currency currency)? updateToCurrency,
    TResult Function(double amount)? updateSendAmount,
    TResult Function(double amount)? updateReceiveAmount,
    TResult Function()? reset,
    TResult Function()? loadExchangeRate,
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
    required TResult Function(ConversionLoadCurrencies value) loadCurrencies,
    required TResult Function(ConversionConvertAuto value) convertAuto,
    required TResult Function(ConversionUpdateFromCurrency value)
    updateFromCurrency,
    required TResult Function(ConversionUpdateToCurrency value)
    updateToCurrency,
    required TResult Function(ConversionUpdateSendAmount value)
    updateSendAmount,
    required TResult Function(ConversionUpdateReceiveAmount value)
    updateReceiveAmount,
    required TResult Function(ConversionReset value) reset,
    required TResult Function(ConversionLoadExchangeRate value)
    loadExchangeRate,
  }) {
    return reset(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConversionLoadCurrencies value)? loadCurrencies,
    TResult? Function(ConversionConvertAuto value)? convertAuto,
    TResult? Function(ConversionUpdateFromCurrency value)? updateFromCurrency,
    TResult? Function(ConversionUpdateToCurrency value)? updateToCurrency,
    TResult? Function(ConversionUpdateSendAmount value)? updateSendAmount,
    TResult? Function(ConversionUpdateReceiveAmount value)? updateReceiveAmount,
    TResult? Function(ConversionReset value)? reset,
    TResult? Function(ConversionLoadExchangeRate value)? loadExchangeRate,
  }) {
    return reset?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConversionLoadCurrencies value)? loadCurrencies,
    TResult Function(ConversionConvertAuto value)? convertAuto,
    TResult Function(ConversionUpdateFromCurrency value)? updateFromCurrency,
    TResult Function(ConversionUpdateToCurrency value)? updateToCurrency,
    TResult Function(ConversionUpdateSendAmount value)? updateSendAmount,
    TResult Function(ConversionUpdateReceiveAmount value)? updateReceiveAmount,
    TResult Function(ConversionReset value)? reset,
    TResult Function(ConversionLoadExchangeRate value)? loadExchangeRate,
    required TResult orElse(),
  }) {
    if (reset != null) {
      return reset(this);
    }
    return orElse();
  }
}

abstract class ConversionReset implements ConversionEvent {
  const factory ConversionReset() = _$ConversionResetImpl;
}

/// @nodoc
abstract class _$$ConversionLoadExchangeRateImplCopyWith<$Res> {
  factory _$$ConversionLoadExchangeRateImplCopyWith(
    _$ConversionLoadExchangeRateImpl value,
    $Res Function(_$ConversionLoadExchangeRateImpl) then,
  ) = __$$ConversionLoadExchangeRateImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ConversionLoadExchangeRateImplCopyWithImpl<$Res>
    extends
        _$ConversionEventCopyWithImpl<$Res, _$ConversionLoadExchangeRateImpl>
    implements _$$ConversionLoadExchangeRateImplCopyWith<$Res> {
  __$$ConversionLoadExchangeRateImplCopyWithImpl(
    _$ConversionLoadExchangeRateImpl _value,
    $Res Function(_$ConversionLoadExchangeRateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ConversionEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ConversionLoadExchangeRateImpl
    with DiagnosticableTreeMixin
    implements ConversionLoadExchangeRate {
  const _$ConversionLoadExchangeRateImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ConversionEvent.loadExchangeRate()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'ConversionEvent.loadExchangeRate'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConversionLoadExchangeRateImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadCurrencies,
    required TResult Function(ConversionMode mode) convertAuto,
    required TResult Function(Currency currency) updateFromCurrency,
    required TResult Function(Currency currency) updateToCurrency,
    required TResult Function(double amount) updateSendAmount,
    required TResult Function(double amount) updateReceiveAmount,
    required TResult Function() reset,
    required TResult Function() loadExchangeRate,
  }) {
    return loadExchangeRate();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadCurrencies,
    TResult? Function(ConversionMode mode)? convertAuto,
    TResult? Function(Currency currency)? updateFromCurrency,
    TResult? Function(Currency currency)? updateToCurrency,
    TResult? Function(double amount)? updateSendAmount,
    TResult? Function(double amount)? updateReceiveAmount,
    TResult? Function()? reset,
    TResult? Function()? loadExchangeRate,
  }) {
    return loadExchangeRate?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadCurrencies,
    TResult Function(ConversionMode mode)? convertAuto,
    TResult Function(Currency currency)? updateFromCurrency,
    TResult Function(Currency currency)? updateToCurrency,
    TResult Function(double amount)? updateSendAmount,
    TResult Function(double amount)? updateReceiveAmount,
    TResult Function()? reset,
    TResult Function()? loadExchangeRate,
    required TResult orElse(),
  }) {
    if (loadExchangeRate != null) {
      return loadExchangeRate();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConversionLoadCurrencies value) loadCurrencies,
    required TResult Function(ConversionConvertAuto value) convertAuto,
    required TResult Function(ConversionUpdateFromCurrency value)
    updateFromCurrency,
    required TResult Function(ConversionUpdateToCurrency value)
    updateToCurrency,
    required TResult Function(ConversionUpdateSendAmount value)
    updateSendAmount,
    required TResult Function(ConversionUpdateReceiveAmount value)
    updateReceiveAmount,
    required TResult Function(ConversionReset value) reset,
    required TResult Function(ConversionLoadExchangeRate value)
    loadExchangeRate,
  }) {
    return loadExchangeRate(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConversionLoadCurrencies value)? loadCurrencies,
    TResult? Function(ConversionConvertAuto value)? convertAuto,
    TResult? Function(ConversionUpdateFromCurrency value)? updateFromCurrency,
    TResult? Function(ConversionUpdateToCurrency value)? updateToCurrency,
    TResult? Function(ConversionUpdateSendAmount value)? updateSendAmount,
    TResult? Function(ConversionUpdateReceiveAmount value)? updateReceiveAmount,
    TResult? Function(ConversionReset value)? reset,
    TResult? Function(ConversionLoadExchangeRate value)? loadExchangeRate,
  }) {
    return loadExchangeRate?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConversionLoadCurrencies value)? loadCurrencies,
    TResult Function(ConversionConvertAuto value)? convertAuto,
    TResult Function(ConversionUpdateFromCurrency value)? updateFromCurrency,
    TResult Function(ConversionUpdateToCurrency value)? updateToCurrency,
    TResult Function(ConversionUpdateSendAmount value)? updateSendAmount,
    TResult Function(ConversionUpdateReceiveAmount value)? updateReceiveAmount,
    TResult Function(ConversionReset value)? reset,
    TResult Function(ConversionLoadExchangeRate value)? loadExchangeRate,
    required TResult orElse(),
  }) {
    if (loadExchangeRate != null) {
      return loadExchangeRate(this);
    }
    return orElse();
  }
}

abstract class ConversionLoadExchangeRate implements ConversionEvent {
  const factory ConversionLoadExchangeRate() = _$ConversionLoadExchangeRateImpl;
}

/// @nodoc
mixin _$ConversionState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionMode mode,
      ConversionResponse? conversionResult,
      double? currentRate,
      String? errorMessage,
    )
    loaded,
    required TResult Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionResponse conversionResult,
      ConversionMode mode,
      double? currentRate,
    )
    converted,
    required TResult Function(String message) error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionMode mode,
      ConversionResponse? conversionResult,
      double? currentRate,
      String? errorMessage,
    )?
    loaded,
    TResult? Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionResponse conversionResult,
      ConversionMode mode,
      double? currentRate,
    )?
    converted,
    TResult? Function(String message)? error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionMode mode,
      ConversionResponse? conversionResult,
      double? currentRate,
      String? errorMessage,
    )?
    loaded,
    TResult Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionResponse conversionResult,
      ConversionMode mode,
      double? currentRate,
    )?
    converted,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConversionInitial value) initial,
    required TResult Function(ConversionLoading value) loading,
    required TResult Function(ConversionLoaded value) loaded,
    required TResult Function(ConversionConverted value) converted,
    required TResult Function(ConversionError value) error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConversionInitial value)? initial,
    TResult? Function(ConversionLoading value)? loading,
    TResult? Function(ConversionLoaded value)? loaded,
    TResult? Function(ConversionConverted value)? converted,
    TResult? Function(ConversionError value)? error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConversionInitial value)? initial,
    TResult Function(ConversionLoading value)? loading,
    TResult Function(ConversionLoaded value)? loaded,
    TResult Function(ConversionConverted value)? converted,
    TResult Function(ConversionError value)? error,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ConversionStateCopyWith<$Res> {
  factory $ConversionStateCopyWith(
    ConversionState value,
    $Res Function(ConversionState) then,
  ) = _$ConversionStateCopyWithImpl<$Res, ConversionState>;
}

/// @nodoc
class _$ConversionStateCopyWithImpl<$Res, $Val extends ConversionState>
    implements $ConversionStateCopyWith<$Res> {
  _$ConversionStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ConversionState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$ConversionInitialImplCopyWith<$Res> {
  factory _$$ConversionInitialImplCopyWith(
    _$ConversionInitialImpl value,
    $Res Function(_$ConversionInitialImpl) then,
  ) = __$$ConversionInitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ConversionInitialImplCopyWithImpl<$Res>
    extends _$ConversionStateCopyWithImpl<$Res, _$ConversionInitialImpl>
    implements _$$ConversionInitialImplCopyWith<$Res> {
  __$$ConversionInitialImplCopyWithImpl(
    _$ConversionInitialImpl _value,
    $Res Function(_$ConversionInitialImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ConversionState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ConversionInitialImpl
    with DiagnosticableTreeMixin
    implements ConversionInitial {
  const _$ConversionInitialImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ConversionState.initial()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(DiagnosticsProperty('type', 'ConversionState.initial'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ConversionInitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionMode mode,
      ConversionResponse? conversionResult,
      double? currentRate,
      String? errorMessage,
    )
    loaded,
    required TResult Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionResponse conversionResult,
      ConversionMode mode,
      double? currentRate,
    )
    converted,
    required TResult Function(String message) error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionMode mode,
      ConversionResponse? conversionResult,
      double? currentRate,
      String? errorMessage,
    )?
    loaded,
    TResult? Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionResponse conversionResult,
      ConversionMode mode,
      double? currentRate,
    )?
    converted,
    TResult? Function(String message)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionMode mode,
      ConversionResponse? conversionResult,
      double? currentRate,
      String? errorMessage,
    )?
    loaded,
    TResult Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionResponse conversionResult,
      ConversionMode mode,
      double? currentRate,
    )?
    converted,
    TResult Function(String message)? error,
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
    required TResult Function(ConversionInitial value) initial,
    required TResult Function(ConversionLoading value) loading,
    required TResult Function(ConversionLoaded value) loaded,
    required TResult Function(ConversionConverted value) converted,
    required TResult Function(ConversionError value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConversionInitial value)? initial,
    TResult? Function(ConversionLoading value)? loading,
    TResult? Function(ConversionLoaded value)? loaded,
    TResult? Function(ConversionConverted value)? converted,
    TResult? Function(ConversionError value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConversionInitial value)? initial,
    TResult Function(ConversionLoading value)? loading,
    TResult Function(ConversionLoaded value)? loaded,
    TResult Function(ConversionConverted value)? converted,
    TResult Function(ConversionError value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class ConversionInitial implements ConversionState {
  const factory ConversionInitial() = _$ConversionInitialImpl;
}

/// @nodoc
abstract class _$$ConversionLoadingImplCopyWith<$Res> {
  factory _$$ConversionLoadingImplCopyWith(
    _$ConversionLoadingImpl value,
    $Res Function(_$ConversionLoadingImpl) then,
  ) = __$$ConversionLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ConversionLoadingImplCopyWithImpl<$Res>
    extends _$ConversionStateCopyWithImpl<$Res, _$ConversionLoadingImpl>
    implements _$$ConversionLoadingImplCopyWith<$Res> {
  __$$ConversionLoadingImplCopyWithImpl(
    _$ConversionLoadingImpl _value,
    $Res Function(_$ConversionLoadingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ConversionState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ConversionLoadingImpl
    with DiagnosticableTreeMixin
    implements ConversionLoading {
  const _$ConversionLoadingImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ConversionState.loading()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(DiagnosticsProperty('type', 'ConversionState.loading'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ConversionLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionMode mode,
      ConversionResponse? conversionResult,
      double? currentRate,
      String? errorMessage,
    )
    loaded,
    required TResult Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionResponse conversionResult,
      ConversionMode mode,
      double? currentRate,
    )
    converted,
    required TResult Function(String message) error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionMode mode,
      ConversionResponse? conversionResult,
      double? currentRate,
      String? errorMessage,
    )?
    loaded,
    TResult? Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionResponse conversionResult,
      ConversionMode mode,
      double? currentRate,
    )?
    converted,
    TResult? Function(String message)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionMode mode,
      ConversionResponse? conversionResult,
      double? currentRate,
      String? errorMessage,
    )?
    loaded,
    TResult Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionResponse conversionResult,
      ConversionMode mode,
      double? currentRate,
    )?
    converted,
    TResult Function(String message)? error,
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
    required TResult Function(ConversionInitial value) initial,
    required TResult Function(ConversionLoading value) loading,
    required TResult Function(ConversionLoaded value) loaded,
    required TResult Function(ConversionConverted value) converted,
    required TResult Function(ConversionError value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConversionInitial value)? initial,
    TResult? Function(ConversionLoading value)? loading,
    TResult? Function(ConversionLoaded value)? loaded,
    TResult? Function(ConversionConverted value)? converted,
    TResult? Function(ConversionError value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConversionInitial value)? initial,
    TResult Function(ConversionLoading value)? loading,
    TResult Function(ConversionLoaded value)? loaded,
    TResult Function(ConversionConverted value)? converted,
    TResult Function(ConversionError value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class ConversionLoading implements ConversionState {
  const factory ConversionLoading() = _$ConversionLoadingImpl;
}

/// @nodoc
abstract class _$$ConversionLoadedImplCopyWith<$Res> {
  factory _$$ConversionLoadedImplCopyWith(
    _$ConversionLoadedImpl value,
    $Res Function(_$ConversionLoadedImpl) then,
  ) = __$$ConversionLoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({
    List<Currency> currencies,
    Currency fromCurrency,
    Currency toCurrency,
    double sendAmount,
    double receiveAmount,
    ConversionMode mode,
    ConversionResponse? conversionResult,
    double? currentRate,
    String? errorMessage,
  });

  $CurrencyCopyWith<$Res> get fromCurrency;
  $CurrencyCopyWith<$Res> get toCurrency;
  $ConversionResponseCopyWith<$Res>? get conversionResult;
}

/// @nodoc
class __$$ConversionLoadedImplCopyWithImpl<$Res>
    extends _$ConversionStateCopyWithImpl<$Res, _$ConversionLoadedImpl>
    implements _$$ConversionLoadedImplCopyWith<$Res> {
  __$$ConversionLoadedImplCopyWithImpl(
    _$ConversionLoadedImpl _value,
    $Res Function(_$ConversionLoadedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ConversionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currencies = null,
    Object? fromCurrency = null,
    Object? toCurrency = null,
    Object? sendAmount = null,
    Object? receiveAmount = null,
    Object? mode = null,
    Object? conversionResult = freezed,
    Object? currentRate = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(
      _$ConversionLoadedImpl(
        currencies: null == currencies
            ? _value._currencies
            : currencies // ignore: cast_nullable_to_non_nullable
                  as List<Currency>,
        fromCurrency: null == fromCurrency
            ? _value.fromCurrency
            : fromCurrency // ignore: cast_nullable_to_non_nullable
                  as Currency,
        toCurrency: null == toCurrency
            ? _value.toCurrency
            : toCurrency // ignore: cast_nullable_to_non_nullable
                  as Currency,
        sendAmount: null == sendAmount
            ? _value.sendAmount
            : sendAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        receiveAmount: null == receiveAmount
            ? _value.receiveAmount
            : receiveAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        mode: null == mode
            ? _value.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as ConversionMode,
        conversionResult: freezed == conversionResult
            ? _value.conversionResult
            : conversionResult // ignore: cast_nullable_to_non_nullable
                  as ConversionResponse?,
        currentRate: freezed == currentRate
            ? _value.currentRate
            : currentRate // ignore: cast_nullable_to_non_nullable
                  as double?,
        errorMessage: freezed == errorMessage
            ? _value.errorMessage
            : errorMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }

  /// Create a copy of ConversionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CurrencyCopyWith<$Res> get fromCurrency {
    return $CurrencyCopyWith<$Res>(_value.fromCurrency, (value) {
      return _then(_value.copyWith(fromCurrency: value));
    });
  }

  /// Create a copy of ConversionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CurrencyCopyWith<$Res> get toCurrency {
    return $CurrencyCopyWith<$Res>(_value.toCurrency, (value) {
      return _then(_value.copyWith(toCurrency: value));
    });
  }

  /// Create a copy of ConversionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ConversionResponseCopyWith<$Res>? get conversionResult {
    if (_value.conversionResult == null) {
      return null;
    }

    return $ConversionResponseCopyWith<$Res>(_value.conversionResult!, (value) {
      return _then(_value.copyWith(conversionResult: value));
    });
  }
}

/// @nodoc

class _$ConversionLoadedImpl
    with DiagnosticableTreeMixin
    implements ConversionLoaded {
  const _$ConversionLoadedImpl({
    required final List<Currency> currencies,
    required this.fromCurrency,
    required this.toCurrency,
    required this.sendAmount,
    required this.receiveAmount,
    required this.mode,
    this.conversionResult,
    this.currentRate,
    this.errorMessage,
  }) : _currencies = currencies;

  final List<Currency> _currencies;
  @override
  List<Currency> get currencies {
    if (_currencies is EqualUnmodifiableListView) return _currencies;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_currencies);
  }

  @override
  final Currency fromCurrency;
  @override
  final Currency toCurrency;
  @override
  final double sendAmount;
  @override
  final double receiveAmount;
  @override
  final ConversionMode mode;
  @override
  final ConversionResponse? conversionResult;
  @override
  final double? currentRate;
  @override
  final String? errorMessage;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ConversionState.loaded(currencies: $currencies, fromCurrency: $fromCurrency, toCurrency: $toCurrency, sendAmount: $sendAmount, receiveAmount: $receiveAmount, mode: $mode, conversionResult: $conversionResult, currentRate: $currentRate, errorMessage: $errorMessage)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'ConversionState.loaded'))
      ..add(DiagnosticsProperty('currencies', currencies))
      ..add(DiagnosticsProperty('fromCurrency', fromCurrency))
      ..add(DiagnosticsProperty('toCurrency', toCurrency))
      ..add(DiagnosticsProperty('sendAmount', sendAmount))
      ..add(DiagnosticsProperty('receiveAmount', receiveAmount))
      ..add(DiagnosticsProperty('mode', mode))
      ..add(DiagnosticsProperty('conversionResult', conversionResult))
      ..add(DiagnosticsProperty('currentRate', currentRate))
      ..add(DiagnosticsProperty('errorMessage', errorMessage));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConversionLoadedImpl &&
            const DeepCollectionEquality().equals(
              other._currencies,
              _currencies,
            ) &&
            (identical(other.fromCurrency, fromCurrency) ||
                other.fromCurrency == fromCurrency) &&
            (identical(other.toCurrency, toCurrency) ||
                other.toCurrency == toCurrency) &&
            (identical(other.sendAmount, sendAmount) ||
                other.sendAmount == sendAmount) &&
            (identical(other.receiveAmount, receiveAmount) ||
                other.receiveAmount == receiveAmount) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.conversionResult, conversionResult) ||
                other.conversionResult == conversionResult) &&
            (identical(other.currentRate, currentRate) ||
                other.currentRate == currentRate) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_currencies),
    fromCurrency,
    toCurrency,
    sendAmount,
    receiveAmount,
    mode,
    conversionResult,
    currentRate,
    errorMessage,
  );

  /// Create a copy of ConversionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ConversionLoadedImplCopyWith<_$ConversionLoadedImpl> get copyWith =>
      __$$ConversionLoadedImplCopyWithImpl<_$ConversionLoadedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionMode mode,
      ConversionResponse? conversionResult,
      double? currentRate,
      String? errorMessage,
    )
    loaded,
    required TResult Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionResponse conversionResult,
      ConversionMode mode,
      double? currentRate,
    )
    converted,
    required TResult Function(String message) error,
  }) {
    return loaded(
      currencies,
      fromCurrency,
      toCurrency,
      sendAmount,
      receiveAmount,
      mode,
      conversionResult,
      currentRate,
      errorMessage,
    );
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionMode mode,
      ConversionResponse? conversionResult,
      double? currentRate,
      String? errorMessage,
    )?
    loaded,
    TResult? Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionResponse conversionResult,
      ConversionMode mode,
      double? currentRate,
    )?
    converted,
    TResult? Function(String message)? error,
  }) {
    return loaded?.call(
      currencies,
      fromCurrency,
      toCurrency,
      sendAmount,
      receiveAmount,
      mode,
      conversionResult,
      currentRate,
      errorMessage,
    );
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionMode mode,
      ConversionResponse? conversionResult,
      double? currentRate,
      String? errorMessage,
    )?
    loaded,
    TResult Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionResponse conversionResult,
      ConversionMode mode,
      double? currentRate,
    )?
    converted,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(
        currencies,
        fromCurrency,
        toCurrency,
        sendAmount,
        receiveAmount,
        mode,
        conversionResult,
        currentRate,
        errorMessage,
      );
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConversionInitial value) initial,
    required TResult Function(ConversionLoading value) loading,
    required TResult Function(ConversionLoaded value) loaded,
    required TResult Function(ConversionConverted value) converted,
    required TResult Function(ConversionError value) error,
  }) {
    return loaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConversionInitial value)? initial,
    TResult? Function(ConversionLoading value)? loading,
    TResult? Function(ConversionLoaded value)? loaded,
    TResult? Function(ConversionConverted value)? converted,
    TResult? Function(ConversionError value)? error,
  }) {
    return loaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConversionInitial value)? initial,
    TResult Function(ConversionLoading value)? loading,
    TResult Function(ConversionLoaded value)? loaded,
    TResult Function(ConversionConverted value)? converted,
    TResult Function(ConversionError value)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(this);
    }
    return orElse();
  }
}

abstract class ConversionLoaded implements ConversionState {
  const factory ConversionLoaded({
    required final List<Currency> currencies,
    required final Currency fromCurrency,
    required final Currency toCurrency,
    required final double sendAmount,
    required final double receiveAmount,
    required final ConversionMode mode,
    final ConversionResponse? conversionResult,
    final double? currentRate,
    final String? errorMessage,
  }) = _$ConversionLoadedImpl;

  List<Currency> get currencies;
  Currency get fromCurrency;
  Currency get toCurrency;
  double get sendAmount;
  double get receiveAmount;
  ConversionMode get mode;
  ConversionResponse? get conversionResult;
  double? get currentRate;
  String? get errorMessage;

  /// Create a copy of ConversionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ConversionLoadedImplCopyWith<_$ConversionLoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ConversionConvertedImplCopyWith<$Res> {
  factory _$$ConversionConvertedImplCopyWith(
    _$ConversionConvertedImpl value,
    $Res Function(_$ConversionConvertedImpl) then,
  ) = __$$ConversionConvertedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({
    List<Currency> currencies,
    Currency fromCurrency,
    Currency toCurrency,
    double sendAmount,
    double receiveAmount,
    ConversionResponse conversionResult,
    ConversionMode mode,
    double? currentRate,
  });

  $CurrencyCopyWith<$Res> get fromCurrency;
  $CurrencyCopyWith<$Res> get toCurrency;
  $ConversionResponseCopyWith<$Res> get conversionResult;
}

/// @nodoc
class __$$ConversionConvertedImplCopyWithImpl<$Res>
    extends _$ConversionStateCopyWithImpl<$Res, _$ConversionConvertedImpl>
    implements _$$ConversionConvertedImplCopyWith<$Res> {
  __$$ConversionConvertedImplCopyWithImpl(
    _$ConversionConvertedImpl _value,
    $Res Function(_$ConversionConvertedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ConversionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currencies = null,
    Object? fromCurrency = null,
    Object? toCurrency = null,
    Object? sendAmount = null,
    Object? receiveAmount = null,
    Object? conversionResult = null,
    Object? mode = null,
    Object? currentRate = freezed,
  }) {
    return _then(
      _$ConversionConvertedImpl(
        currencies: null == currencies
            ? _value._currencies
            : currencies // ignore: cast_nullable_to_non_nullable
                  as List<Currency>,
        fromCurrency: null == fromCurrency
            ? _value.fromCurrency
            : fromCurrency // ignore: cast_nullable_to_non_nullable
                  as Currency,
        toCurrency: null == toCurrency
            ? _value.toCurrency
            : toCurrency // ignore: cast_nullable_to_non_nullable
                  as Currency,
        sendAmount: null == sendAmount
            ? _value.sendAmount
            : sendAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        receiveAmount: null == receiveAmount
            ? _value.receiveAmount
            : receiveAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        conversionResult: null == conversionResult
            ? _value.conversionResult
            : conversionResult // ignore: cast_nullable_to_non_nullable
                  as ConversionResponse,
        mode: null == mode
            ? _value.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as ConversionMode,
        currentRate: freezed == currentRate
            ? _value.currentRate
            : currentRate // ignore: cast_nullable_to_non_nullable
                  as double?,
      ),
    );
  }

  /// Create a copy of ConversionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CurrencyCopyWith<$Res> get fromCurrency {
    return $CurrencyCopyWith<$Res>(_value.fromCurrency, (value) {
      return _then(_value.copyWith(fromCurrency: value));
    });
  }

  /// Create a copy of ConversionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CurrencyCopyWith<$Res> get toCurrency {
    return $CurrencyCopyWith<$Res>(_value.toCurrency, (value) {
      return _then(_value.copyWith(toCurrency: value));
    });
  }

  /// Create a copy of ConversionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ConversionResponseCopyWith<$Res> get conversionResult {
    return $ConversionResponseCopyWith<$Res>(_value.conversionResult, (value) {
      return _then(_value.copyWith(conversionResult: value));
    });
  }
}

/// @nodoc

class _$ConversionConvertedImpl
    with DiagnosticableTreeMixin
    implements ConversionConverted {
  const _$ConversionConvertedImpl({
    required final List<Currency> currencies,
    required this.fromCurrency,
    required this.toCurrency,
    required this.sendAmount,
    required this.receiveAmount,
    required this.conversionResult,
    required this.mode,
    this.currentRate,
  }) : _currencies = currencies;

  final List<Currency> _currencies;
  @override
  List<Currency> get currencies {
    if (_currencies is EqualUnmodifiableListView) return _currencies;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_currencies);
  }

  @override
  final Currency fromCurrency;
  @override
  final Currency toCurrency;
  @override
  final double sendAmount;
  @override
  final double receiveAmount;
  @override
  final ConversionResponse conversionResult;
  @override
  final ConversionMode mode;
  @override
  final double? currentRate;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ConversionState.converted(currencies: $currencies, fromCurrency: $fromCurrency, toCurrency: $toCurrency, sendAmount: $sendAmount, receiveAmount: $receiveAmount, conversionResult: $conversionResult, mode: $mode, currentRate: $currentRate)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'ConversionState.converted'))
      ..add(DiagnosticsProperty('currencies', currencies))
      ..add(DiagnosticsProperty('fromCurrency', fromCurrency))
      ..add(DiagnosticsProperty('toCurrency', toCurrency))
      ..add(DiagnosticsProperty('sendAmount', sendAmount))
      ..add(DiagnosticsProperty('receiveAmount', receiveAmount))
      ..add(DiagnosticsProperty('conversionResult', conversionResult))
      ..add(DiagnosticsProperty('mode', mode))
      ..add(DiagnosticsProperty('currentRate', currentRate));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConversionConvertedImpl &&
            const DeepCollectionEquality().equals(
              other._currencies,
              _currencies,
            ) &&
            (identical(other.fromCurrency, fromCurrency) ||
                other.fromCurrency == fromCurrency) &&
            (identical(other.toCurrency, toCurrency) ||
                other.toCurrency == toCurrency) &&
            (identical(other.sendAmount, sendAmount) ||
                other.sendAmount == sendAmount) &&
            (identical(other.receiveAmount, receiveAmount) ||
                other.receiveAmount == receiveAmount) &&
            (identical(other.conversionResult, conversionResult) ||
                other.conversionResult == conversionResult) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.currentRate, currentRate) ||
                other.currentRate == currentRate));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_currencies),
    fromCurrency,
    toCurrency,
    sendAmount,
    receiveAmount,
    conversionResult,
    mode,
    currentRate,
  );

  /// Create a copy of ConversionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ConversionConvertedImplCopyWith<_$ConversionConvertedImpl> get copyWith =>
      __$$ConversionConvertedImplCopyWithImpl<_$ConversionConvertedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionMode mode,
      ConversionResponse? conversionResult,
      double? currentRate,
      String? errorMessage,
    )
    loaded,
    required TResult Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionResponse conversionResult,
      ConversionMode mode,
      double? currentRate,
    )
    converted,
    required TResult Function(String message) error,
  }) {
    return converted(
      currencies,
      fromCurrency,
      toCurrency,
      sendAmount,
      receiveAmount,
      conversionResult,
      mode,
      currentRate,
    );
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionMode mode,
      ConversionResponse? conversionResult,
      double? currentRate,
      String? errorMessage,
    )?
    loaded,
    TResult? Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionResponse conversionResult,
      ConversionMode mode,
      double? currentRate,
    )?
    converted,
    TResult? Function(String message)? error,
  }) {
    return converted?.call(
      currencies,
      fromCurrency,
      toCurrency,
      sendAmount,
      receiveAmount,
      conversionResult,
      mode,
      currentRate,
    );
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionMode mode,
      ConversionResponse? conversionResult,
      double? currentRate,
      String? errorMessage,
    )?
    loaded,
    TResult Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionResponse conversionResult,
      ConversionMode mode,
      double? currentRate,
    )?
    converted,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (converted != null) {
      return converted(
        currencies,
        fromCurrency,
        toCurrency,
        sendAmount,
        receiveAmount,
        conversionResult,
        mode,
        currentRate,
      );
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConversionInitial value) initial,
    required TResult Function(ConversionLoading value) loading,
    required TResult Function(ConversionLoaded value) loaded,
    required TResult Function(ConversionConverted value) converted,
    required TResult Function(ConversionError value) error,
  }) {
    return converted(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConversionInitial value)? initial,
    TResult? Function(ConversionLoading value)? loading,
    TResult? Function(ConversionLoaded value)? loaded,
    TResult? Function(ConversionConverted value)? converted,
    TResult? Function(ConversionError value)? error,
  }) {
    return converted?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConversionInitial value)? initial,
    TResult Function(ConversionLoading value)? loading,
    TResult Function(ConversionLoaded value)? loaded,
    TResult Function(ConversionConverted value)? converted,
    TResult Function(ConversionError value)? error,
    required TResult orElse(),
  }) {
    if (converted != null) {
      return converted(this);
    }
    return orElse();
  }
}

abstract class ConversionConverted implements ConversionState {
  const factory ConversionConverted({
    required final List<Currency> currencies,
    required final Currency fromCurrency,
    required final Currency toCurrency,
    required final double sendAmount,
    required final double receiveAmount,
    required final ConversionResponse conversionResult,
    required final ConversionMode mode,
    final double? currentRate,
  }) = _$ConversionConvertedImpl;

  List<Currency> get currencies;
  Currency get fromCurrency;
  Currency get toCurrency;
  double get sendAmount;
  double get receiveAmount;
  ConversionResponse get conversionResult;
  ConversionMode get mode;
  double? get currentRate;

  /// Create a copy of ConversionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ConversionConvertedImplCopyWith<_$ConversionConvertedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ConversionErrorImplCopyWith<$Res> {
  factory _$$ConversionErrorImplCopyWith(
    _$ConversionErrorImpl value,
    $Res Function(_$ConversionErrorImpl) then,
  ) = __$$ConversionErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$ConversionErrorImplCopyWithImpl<$Res>
    extends _$ConversionStateCopyWithImpl<$Res, _$ConversionErrorImpl>
    implements _$$ConversionErrorImplCopyWith<$Res> {
  __$$ConversionErrorImplCopyWithImpl(
    _$ConversionErrorImpl _value,
    $Res Function(_$ConversionErrorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ConversionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null}) {
    return _then(
      _$ConversionErrorImpl(
        null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$ConversionErrorImpl
    with DiagnosticableTreeMixin
    implements ConversionError {
  const _$ConversionErrorImpl(this.message);

  @override
  final String message;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ConversionState.error(message: $message)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'ConversionState.error'))
      ..add(DiagnosticsProperty('message', message));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConversionErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of ConversionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ConversionErrorImplCopyWith<_$ConversionErrorImpl> get copyWith =>
      __$$ConversionErrorImplCopyWithImpl<_$ConversionErrorImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionMode mode,
      ConversionResponse? conversionResult,
      double? currentRate,
      String? errorMessage,
    )
    loaded,
    required TResult Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionResponse conversionResult,
      ConversionMode mode,
      double? currentRate,
    )
    converted,
    required TResult Function(String message) error,
  }) {
    return error(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionMode mode,
      ConversionResponse? conversionResult,
      double? currentRate,
      String? errorMessage,
    )?
    loaded,
    TResult? Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionResponse conversionResult,
      ConversionMode mode,
      double? currentRate,
    )?
    converted,
    TResult? Function(String message)? error,
  }) {
    return error?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionMode mode,
      ConversionResponse? conversionResult,
      double? currentRate,
      String? errorMessage,
    )?
    loaded,
    TResult Function(
      List<Currency> currencies,
      Currency fromCurrency,
      Currency toCurrency,
      double sendAmount,
      double receiveAmount,
      ConversionResponse conversionResult,
      ConversionMode mode,
      double? currentRate,
    )?
    converted,
    TResult Function(String message)? error,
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
    required TResult Function(ConversionInitial value) initial,
    required TResult Function(ConversionLoading value) loading,
    required TResult Function(ConversionLoaded value) loaded,
    required TResult Function(ConversionConverted value) converted,
    required TResult Function(ConversionError value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConversionInitial value)? initial,
    TResult? Function(ConversionLoading value)? loading,
    TResult? Function(ConversionLoaded value)? loaded,
    TResult? Function(ConversionConverted value)? converted,
    TResult? Function(ConversionError value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConversionInitial value)? initial,
    TResult Function(ConversionLoading value)? loading,
    TResult Function(ConversionLoaded value)? loaded,
    TResult Function(ConversionConverted value)? converted,
    TResult Function(ConversionError value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class ConversionError implements ConversionState {
  const factory ConversionError(final String message) = _$ConversionErrorImpl;

  String get message;

  /// Create a copy of ConversionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ConversionErrorImplCopyWith<_$ConversionErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
