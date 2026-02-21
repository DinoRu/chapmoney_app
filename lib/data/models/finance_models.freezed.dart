// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'finance_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Currency _$CurrencyFromJson(Map<String, dynamic> json) {
  return _Currency.fromJson(json);
}

/// @nodoc
mixin _$Currency {
  String get id => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get symbol => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this Currency to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Currency
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CurrencyCopyWith<Currency> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CurrencyCopyWith<$Res> {
  factory $CurrencyCopyWith(Currency value, $Res Function(Currency) then) =
      _$CurrencyCopyWithImpl<$Res, Currency>;
  @useResult
  $Res call({
    String id,
    String code,
    String name,
    String symbol,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$CurrencyCopyWithImpl<$Res, $Val extends Currency>
    implements $CurrencyCopyWith<$Res> {
  _$CurrencyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Currency
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? code = null,
    Object? name = null,
    Object? symbol = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            symbol: null == symbol
                ? _value.symbol
                : symbol // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CurrencyImplCopyWith<$Res>
    implements $CurrencyCopyWith<$Res> {
  factory _$$CurrencyImplCopyWith(
    _$CurrencyImpl value,
    $Res Function(_$CurrencyImpl) then,
  ) = __$$CurrencyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String code,
    String name,
    String symbol,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$CurrencyImplCopyWithImpl<$Res>
    extends _$CurrencyCopyWithImpl<$Res, _$CurrencyImpl>
    implements _$$CurrencyImplCopyWith<$Res> {
  __$$CurrencyImplCopyWithImpl(
    _$CurrencyImpl _value,
    $Res Function(_$CurrencyImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Currency
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? code = null,
    Object? name = null,
    Object? symbol = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$CurrencyImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        symbol: null == symbol
            ? _value.symbol
            : symbol // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CurrencyImpl implements _Currency {
  const _$CurrencyImpl({
    required this.id,
    required this.code,
    required this.name,
    required this.symbol,
    this.createdAt,
    this.updatedAt,
  });

  factory _$CurrencyImpl.fromJson(Map<String, dynamic> json) =>
      _$$CurrencyImplFromJson(json);

  @override
  final String id;
  @override
  final String code;
  @override
  final String name;
  @override
  final String symbol;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'Currency(id: $id, code: $code, name: $name, symbol: $symbol, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CurrencyImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.symbol, symbol) || other.symbol == symbol) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, code, name, symbol, createdAt, updatedAt);

  /// Create a copy of Currency
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CurrencyImplCopyWith<_$CurrencyImpl> get copyWith =>
      __$$CurrencyImplCopyWithImpl<_$CurrencyImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CurrencyImplToJson(this);
  }
}

abstract class _Currency implements Currency {
  const factory _Currency({
    required final String id,
    required final String code,
    required final String name,
    required final String symbol,
    final DateTime? createdAt,
    final DateTime? updatedAt,
  }) = _$CurrencyImpl;

  factory _Currency.fromJson(Map<String, dynamic> json) =
      _$CurrencyImpl.fromJson;

  @override
  String get id;
  @override
  String get code;
  @override
  String get name;
  @override
  String get symbol;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of Currency
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CurrencyImplCopyWith<_$CurrencyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ExchangeRate _$ExchangeRateFromJson(Map<String, dynamic> json) {
  return _ExchangeRate.fromJson(json);
}

/// @nodoc
mixin _$ExchangeRate {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'from_currency')
  String get fromCurrency => throw _privateConstructorUsedError;
  @JsonKey(name: 'to_currency')
  String get toCurrency => throw _privateConstructorUsedError;
  double get rate => throw _privateConstructorUsedError;

  /// Serializes this ExchangeRate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExchangeRate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExchangeRateCopyWith<ExchangeRate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExchangeRateCopyWith<$Res> {
  factory $ExchangeRateCopyWith(
    ExchangeRate value,
    $Res Function(ExchangeRate) then,
  ) = _$ExchangeRateCopyWithImpl<$Res, ExchangeRate>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'from_currency') String fromCurrency,
    @JsonKey(name: 'to_currency') String toCurrency,
    double rate,
  });
}

/// @nodoc
class _$ExchangeRateCopyWithImpl<$Res, $Val extends ExchangeRate>
    implements $ExchangeRateCopyWith<$Res> {
  _$ExchangeRateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExchangeRate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fromCurrency = null,
    Object? toCurrency = null,
    Object? rate = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            fromCurrency: null == fromCurrency
                ? _value.fromCurrency
                : fromCurrency // ignore: cast_nullable_to_non_nullable
                      as String,
            toCurrency: null == toCurrency
                ? _value.toCurrency
                : toCurrency // ignore: cast_nullable_to_non_nullable
                      as String,
            rate: null == rate
                ? _value.rate
                : rate // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ExchangeRateImplCopyWith<$Res>
    implements $ExchangeRateCopyWith<$Res> {
  factory _$$ExchangeRateImplCopyWith(
    _$ExchangeRateImpl value,
    $Res Function(_$ExchangeRateImpl) then,
  ) = __$$ExchangeRateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'from_currency') String fromCurrency,
    @JsonKey(name: 'to_currency') String toCurrency,
    double rate,
  });
}

/// @nodoc
class __$$ExchangeRateImplCopyWithImpl<$Res>
    extends _$ExchangeRateCopyWithImpl<$Res, _$ExchangeRateImpl>
    implements _$$ExchangeRateImplCopyWith<$Res> {
  __$$ExchangeRateImplCopyWithImpl(
    _$ExchangeRateImpl _value,
    $Res Function(_$ExchangeRateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExchangeRate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fromCurrency = null,
    Object? toCurrency = null,
    Object? rate = null,
  }) {
    return _then(
      _$ExchangeRateImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        fromCurrency: null == fromCurrency
            ? _value.fromCurrency
            : fromCurrency // ignore: cast_nullable_to_non_nullable
                  as String,
        toCurrency: null == toCurrency
            ? _value.toCurrency
            : toCurrency // ignore: cast_nullable_to_non_nullable
                  as String,
        rate: null == rate
            ? _value.rate
            : rate // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ExchangeRateImpl implements _ExchangeRate {
  const _$ExchangeRateImpl({
    required this.id,
    @JsonKey(name: 'from_currency') required this.fromCurrency,
    @JsonKey(name: 'to_currency') required this.toCurrency,
    required this.rate,
  });

  factory _$ExchangeRateImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExchangeRateImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'from_currency')
  final String fromCurrency;
  @override
  @JsonKey(name: 'to_currency')
  final String toCurrency;
  @override
  final double rate;

  @override
  String toString() {
    return 'ExchangeRate(id: $id, fromCurrency: $fromCurrency, toCurrency: $toCurrency, rate: $rate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExchangeRateImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fromCurrency, fromCurrency) ||
                other.fromCurrency == fromCurrency) &&
            (identical(other.toCurrency, toCurrency) ||
                other.toCurrency == toCurrency) &&
            (identical(other.rate, rate) || other.rate == rate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, fromCurrency, toCurrency, rate);

  /// Create a copy of ExchangeRate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExchangeRateImplCopyWith<_$ExchangeRateImpl> get copyWith =>
      __$$ExchangeRateImplCopyWithImpl<_$ExchangeRateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ExchangeRateImplToJson(this);
  }
}

abstract class _ExchangeRate implements ExchangeRate {
  const factory _ExchangeRate({
    required final String id,
    @JsonKey(name: 'from_currency') required final String fromCurrency,
    @JsonKey(name: 'to_currency') required final String toCurrency,
    required final double rate,
  }) = _$ExchangeRateImpl;

  factory _ExchangeRate.fromJson(Map<String, dynamic> json) =
      _$ExchangeRateImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'from_currency')
  String get fromCurrency;
  @override
  @JsonKey(name: 'to_currency')
  String get toCurrency;
  @override
  double get rate;

  /// Create a copy of ExchangeRate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExchangeRateImplCopyWith<_$ExchangeRateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ExchangeRateDetail _$ExchangeRateDetailFromJson(Map<String, dynamic> json) {
  return _ExchangeRateDetail.fromJson(json);
}

/// @nodoc
mixin _$ExchangeRateDetail {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'from_currency_id')
  String get fromCurrencyId => throw _privateConstructorUsedError;
  @JsonKey(name: 'to_currency_id')
  String get toCurrencyId => throw _privateConstructorUsedError;
  double get rate => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this ExchangeRateDetail to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExchangeRateDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExchangeRateDetailCopyWith<ExchangeRateDetail> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExchangeRateDetailCopyWith<$Res> {
  factory $ExchangeRateDetailCopyWith(
    ExchangeRateDetail value,
    $Res Function(ExchangeRateDetail) then,
  ) = _$ExchangeRateDetailCopyWithImpl<$Res, ExchangeRateDetail>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'from_currency_id') String fromCurrencyId,
    @JsonKey(name: 'to_currency_id') String toCurrencyId,
    double rate,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$ExchangeRateDetailCopyWithImpl<$Res, $Val extends ExchangeRateDetail>
    implements $ExchangeRateDetailCopyWith<$Res> {
  _$ExchangeRateDetailCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExchangeRateDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fromCurrencyId = null,
    Object? toCurrencyId = null,
    Object? rate = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            fromCurrencyId: null == fromCurrencyId
                ? _value.fromCurrencyId
                : fromCurrencyId // ignore: cast_nullable_to_non_nullable
                      as String,
            toCurrencyId: null == toCurrencyId
                ? _value.toCurrencyId
                : toCurrencyId // ignore: cast_nullable_to_non_nullable
                      as String,
            rate: null == rate
                ? _value.rate
                : rate // ignore: cast_nullable_to_non_nullable
                      as double,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ExchangeRateDetailImplCopyWith<$Res>
    implements $ExchangeRateDetailCopyWith<$Res> {
  factory _$$ExchangeRateDetailImplCopyWith(
    _$ExchangeRateDetailImpl value,
    $Res Function(_$ExchangeRateDetailImpl) then,
  ) = __$$ExchangeRateDetailImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'from_currency_id') String fromCurrencyId,
    @JsonKey(name: 'to_currency_id') String toCurrencyId,
    double rate,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$ExchangeRateDetailImplCopyWithImpl<$Res>
    extends _$ExchangeRateDetailCopyWithImpl<$Res, _$ExchangeRateDetailImpl>
    implements _$$ExchangeRateDetailImplCopyWith<$Res> {
  __$$ExchangeRateDetailImplCopyWithImpl(
    _$ExchangeRateDetailImpl _value,
    $Res Function(_$ExchangeRateDetailImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExchangeRateDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fromCurrencyId = null,
    Object? toCurrencyId = null,
    Object? rate = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$ExchangeRateDetailImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        fromCurrencyId: null == fromCurrencyId
            ? _value.fromCurrencyId
            : fromCurrencyId // ignore: cast_nullable_to_non_nullable
                  as String,
        toCurrencyId: null == toCurrencyId
            ? _value.toCurrencyId
            : toCurrencyId // ignore: cast_nullable_to_non_nullable
                  as String,
        rate: null == rate
            ? _value.rate
            : rate // ignore: cast_nullable_to_non_nullable
                  as double,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ExchangeRateDetailImpl implements _ExchangeRateDetail {
  const _$ExchangeRateDetailImpl({
    required this.id,
    @JsonKey(name: 'from_currency_id') required this.fromCurrencyId,
    @JsonKey(name: 'to_currency_id') required this.toCurrencyId,
    required this.rate,
    this.createdAt,
    this.updatedAt,
  });

  factory _$ExchangeRateDetailImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExchangeRateDetailImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'from_currency_id')
  final String fromCurrencyId;
  @override
  @JsonKey(name: 'to_currency_id')
  final String toCurrencyId;
  @override
  final double rate;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'ExchangeRateDetail(id: $id, fromCurrencyId: $fromCurrencyId, toCurrencyId: $toCurrencyId, rate: $rate, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExchangeRateDetailImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fromCurrencyId, fromCurrencyId) ||
                other.fromCurrencyId == fromCurrencyId) &&
            (identical(other.toCurrencyId, toCurrencyId) ||
                other.toCurrencyId == toCurrencyId) &&
            (identical(other.rate, rate) || other.rate == rate) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    fromCurrencyId,
    toCurrencyId,
    rate,
    createdAt,
    updatedAt,
  );

  /// Create a copy of ExchangeRateDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExchangeRateDetailImplCopyWith<_$ExchangeRateDetailImpl> get copyWith =>
      __$$ExchangeRateDetailImplCopyWithImpl<_$ExchangeRateDetailImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ExchangeRateDetailImplToJson(this);
  }
}

abstract class _ExchangeRateDetail implements ExchangeRateDetail {
  const factory _ExchangeRateDetail({
    required final String id,
    @JsonKey(name: 'from_currency_id') required final String fromCurrencyId,
    @JsonKey(name: 'to_currency_id') required final String toCurrencyId,
    required final double rate,
    final DateTime? createdAt,
    final DateTime? updatedAt,
  }) = _$ExchangeRateDetailImpl;

  factory _ExchangeRateDetail.fromJson(Map<String, dynamic> json) =
      _$ExchangeRateDetailImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'from_currency_id')
  String get fromCurrencyId;
  @override
  @JsonKey(name: 'to_currency_id')
  String get toCurrencyId;
  @override
  double get rate;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of ExchangeRateDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExchangeRateDetailImplCopyWith<_$ExchangeRateDetailImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ConversionRequest _$ConversionRequestFromJson(Map<String, dynamic> json) {
  return _ConversionRequest.fromJson(json);
}

/// @nodoc
mixin _$ConversionRequest {
  @JsonKey(name: 'from_currency')
  String get fromCurrency => throw _privateConstructorUsedError;
  @JsonKey(name: 'to_currency')
  String get toCurrency => throw _privateConstructorUsedError;
  @JsonKey(name: 'send_amount')
  double? get sendAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'receive_amount')
  double? get receiveAmount => throw _privateConstructorUsedError;

  /// Serializes this ConversionRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ConversionRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ConversionRequestCopyWith<ConversionRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ConversionRequestCopyWith<$Res> {
  factory $ConversionRequestCopyWith(
    ConversionRequest value,
    $Res Function(ConversionRequest) then,
  ) = _$ConversionRequestCopyWithImpl<$Res, ConversionRequest>;
  @useResult
  $Res call({
    @JsonKey(name: 'from_currency') String fromCurrency,
    @JsonKey(name: 'to_currency') String toCurrency,
    @JsonKey(name: 'send_amount') double? sendAmount,
    @JsonKey(name: 'receive_amount') double? receiveAmount,
  });
}

/// @nodoc
class _$ConversionRequestCopyWithImpl<$Res, $Val extends ConversionRequest>
    implements $ConversionRequestCopyWith<$Res> {
  _$ConversionRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ConversionRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fromCurrency = null,
    Object? toCurrency = null,
    Object? sendAmount = freezed,
    Object? receiveAmount = freezed,
  }) {
    return _then(
      _value.copyWith(
            fromCurrency: null == fromCurrency
                ? _value.fromCurrency
                : fromCurrency // ignore: cast_nullable_to_non_nullable
                      as String,
            toCurrency: null == toCurrency
                ? _value.toCurrency
                : toCurrency // ignore: cast_nullable_to_non_nullable
                      as String,
            sendAmount: freezed == sendAmount
                ? _value.sendAmount
                : sendAmount // ignore: cast_nullable_to_non_nullable
                      as double?,
            receiveAmount: freezed == receiveAmount
                ? _value.receiveAmount
                : receiveAmount // ignore: cast_nullable_to_non_nullable
                      as double?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ConversionRequestImplCopyWith<$Res>
    implements $ConversionRequestCopyWith<$Res> {
  factory _$$ConversionRequestImplCopyWith(
    _$ConversionRequestImpl value,
    $Res Function(_$ConversionRequestImpl) then,
  ) = __$$ConversionRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'from_currency') String fromCurrency,
    @JsonKey(name: 'to_currency') String toCurrency,
    @JsonKey(name: 'send_amount') double? sendAmount,
    @JsonKey(name: 'receive_amount') double? receiveAmount,
  });
}

/// @nodoc
class __$$ConversionRequestImplCopyWithImpl<$Res>
    extends _$ConversionRequestCopyWithImpl<$Res, _$ConversionRequestImpl>
    implements _$$ConversionRequestImplCopyWith<$Res> {
  __$$ConversionRequestImplCopyWithImpl(
    _$ConversionRequestImpl _value,
    $Res Function(_$ConversionRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ConversionRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fromCurrency = null,
    Object? toCurrency = null,
    Object? sendAmount = freezed,
    Object? receiveAmount = freezed,
  }) {
    return _then(
      _$ConversionRequestImpl(
        fromCurrency: null == fromCurrency
            ? _value.fromCurrency
            : fromCurrency // ignore: cast_nullable_to_non_nullable
                  as String,
        toCurrency: null == toCurrency
            ? _value.toCurrency
            : toCurrency // ignore: cast_nullable_to_non_nullable
                  as String,
        sendAmount: freezed == sendAmount
            ? _value.sendAmount
            : sendAmount // ignore: cast_nullable_to_non_nullable
                  as double?,
        receiveAmount: freezed == receiveAmount
            ? _value.receiveAmount
            : receiveAmount // ignore: cast_nullable_to_non_nullable
                  as double?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ConversionRequestImpl implements _ConversionRequest {
  const _$ConversionRequestImpl({
    @JsonKey(name: 'from_currency') required this.fromCurrency,
    @JsonKey(name: 'to_currency') required this.toCurrency,
    @JsonKey(name: 'send_amount') this.sendAmount,
    @JsonKey(name: 'receive_amount') this.receiveAmount,
  });

  factory _$ConversionRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$ConversionRequestImplFromJson(json);

  @override
  @JsonKey(name: 'from_currency')
  final String fromCurrency;
  @override
  @JsonKey(name: 'to_currency')
  final String toCurrency;
  @override
  @JsonKey(name: 'send_amount')
  final double? sendAmount;
  @override
  @JsonKey(name: 'receive_amount')
  final double? receiveAmount;

  @override
  String toString() {
    return 'ConversionRequest(fromCurrency: $fromCurrency, toCurrency: $toCurrency, sendAmount: $sendAmount, receiveAmount: $receiveAmount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConversionRequestImpl &&
            (identical(other.fromCurrency, fromCurrency) ||
                other.fromCurrency == fromCurrency) &&
            (identical(other.toCurrency, toCurrency) ||
                other.toCurrency == toCurrency) &&
            (identical(other.sendAmount, sendAmount) ||
                other.sendAmount == sendAmount) &&
            (identical(other.receiveAmount, receiveAmount) ||
                other.receiveAmount == receiveAmount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    fromCurrency,
    toCurrency,
    sendAmount,
    receiveAmount,
  );

  /// Create a copy of ConversionRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ConversionRequestImplCopyWith<_$ConversionRequestImpl> get copyWith =>
      __$$ConversionRequestImplCopyWithImpl<_$ConversionRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ConversionRequestImplToJson(this);
  }
}

abstract class _ConversionRequest implements ConversionRequest {
  const factory _ConversionRequest({
    @JsonKey(name: 'from_currency') required final String fromCurrency,
    @JsonKey(name: 'to_currency') required final String toCurrency,
    @JsonKey(name: 'send_amount') final double? sendAmount,
    @JsonKey(name: 'receive_amount') final double? receiveAmount,
  }) = _$ConversionRequestImpl;

  factory _ConversionRequest.fromJson(Map<String, dynamic> json) =
      _$ConversionRequestImpl.fromJson;

  @override
  @JsonKey(name: 'from_currency')
  String get fromCurrency;
  @override
  @JsonKey(name: 'to_currency')
  String get toCurrency;
  @override
  @JsonKey(name: 'send_amount')
  double? get sendAmount;
  @override
  @JsonKey(name: 'receive_amount')
  double? get receiveAmount;

  /// Create a copy of ConversionRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ConversionRequestImplCopyWith<_$ConversionRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ConversionResponse _$ConversionResponseFromJson(Map<String, dynamic> json) {
  return _ConversionResponse.fromJson(json);
}

/// @nodoc
mixin _$ConversionResponse {
  @JsonKey(name: 'from_currency')
  String get fromCurrency => throw _privateConstructorUsedError;
  @JsonKey(name: 'to_currency')
  String get toCurrency => throw _privateConstructorUsedError;
  @JsonKey(name: 'send_amount')
  double get sendAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'receive_amount')
  double get receiveAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'exchange_rate')
  double get exchangeRate => throw _privateConstructorUsedError;
  @JsonKey(name: 'conversion_type')
  ConversionType get conversionType => throw _privateConstructorUsedError;
  DateTime? get timestamp => throw _privateConstructorUsedError;

  /// Serializes this ConversionResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ConversionResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ConversionResponseCopyWith<ConversionResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ConversionResponseCopyWith<$Res> {
  factory $ConversionResponseCopyWith(
    ConversionResponse value,
    $Res Function(ConversionResponse) then,
  ) = _$ConversionResponseCopyWithImpl<$Res, ConversionResponse>;
  @useResult
  $Res call({
    @JsonKey(name: 'from_currency') String fromCurrency,
    @JsonKey(name: 'to_currency') String toCurrency,
    @JsonKey(name: 'send_amount') double sendAmount,
    @JsonKey(name: 'receive_amount') double receiveAmount,
    @JsonKey(name: 'exchange_rate') double exchangeRate,
    @JsonKey(name: 'conversion_type') ConversionType conversionType,
    DateTime? timestamp,
  });
}

/// @nodoc
class _$ConversionResponseCopyWithImpl<$Res, $Val extends ConversionResponse>
    implements $ConversionResponseCopyWith<$Res> {
  _$ConversionResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ConversionResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fromCurrency = null,
    Object? toCurrency = null,
    Object? sendAmount = null,
    Object? receiveAmount = null,
    Object? exchangeRate = null,
    Object? conversionType = null,
    Object? timestamp = freezed,
  }) {
    return _then(
      _value.copyWith(
            fromCurrency: null == fromCurrency
                ? _value.fromCurrency
                : fromCurrency // ignore: cast_nullable_to_non_nullable
                      as String,
            toCurrency: null == toCurrency
                ? _value.toCurrency
                : toCurrency // ignore: cast_nullable_to_non_nullable
                      as String,
            sendAmount: null == sendAmount
                ? _value.sendAmount
                : sendAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            receiveAmount: null == receiveAmount
                ? _value.receiveAmount
                : receiveAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            exchangeRate: null == exchangeRate
                ? _value.exchangeRate
                : exchangeRate // ignore: cast_nullable_to_non_nullable
                      as double,
            conversionType: null == conversionType
                ? _value.conversionType
                : conversionType // ignore: cast_nullable_to_non_nullable
                      as ConversionType,
            timestamp: freezed == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ConversionResponseImplCopyWith<$Res>
    implements $ConversionResponseCopyWith<$Res> {
  factory _$$ConversionResponseImplCopyWith(
    _$ConversionResponseImpl value,
    $Res Function(_$ConversionResponseImpl) then,
  ) = __$$ConversionResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'from_currency') String fromCurrency,
    @JsonKey(name: 'to_currency') String toCurrency,
    @JsonKey(name: 'send_amount') double sendAmount,
    @JsonKey(name: 'receive_amount') double receiveAmount,
    @JsonKey(name: 'exchange_rate') double exchangeRate,
    @JsonKey(name: 'conversion_type') ConversionType conversionType,
    DateTime? timestamp,
  });
}

/// @nodoc
class __$$ConversionResponseImplCopyWithImpl<$Res>
    extends _$ConversionResponseCopyWithImpl<$Res, _$ConversionResponseImpl>
    implements _$$ConversionResponseImplCopyWith<$Res> {
  __$$ConversionResponseImplCopyWithImpl(
    _$ConversionResponseImpl _value,
    $Res Function(_$ConversionResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ConversionResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fromCurrency = null,
    Object? toCurrency = null,
    Object? sendAmount = null,
    Object? receiveAmount = null,
    Object? exchangeRate = null,
    Object? conversionType = null,
    Object? timestamp = freezed,
  }) {
    return _then(
      _$ConversionResponseImpl(
        fromCurrency: null == fromCurrency
            ? _value.fromCurrency
            : fromCurrency // ignore: cast_nullable_to_non_nullable
                  as String,
        toCurrency: null == toCurrency
            ? _value.toCurrency
            : toCurrency // ignore: cast_nullable_to_non_nullable
                  as String,
        sendAmount: null == sendAmount
            ? _value.sendAmount
            : sendAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        receiveAmount: null == receiveAmount
            ? _value.receiveAmount
            : receiveAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        exchangeRate: null == exchangeRate
            ? _value.exchangeRate
            : exchangeRate // ignore: cast_nullable_to_non_nullable
                  as double,
        conversionType: null == conversionType
            ? _value.conversionType
            : conversionType // ignore: cast_nullable_to_non_nullable
                  as ConversionType,
        timestamp: freezed == timestamp
            ? _value.timestamp
            : timestamp // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ConversionResponseImpl extends _ConversionResponse {
  const _$ConversionResponseImpl({
    @JsonKey(name: 'from_currency') required this.fromCurrency,
    @JsonKey(name: 'to_currency') required this.toCurrency,
    @JsonKey(name: 'send_amount') required this.sendAmount,
    @JsonKey(name: 'receive_amount') required this.receiveAmount,
    @JsonKey(name: 'exchange_rate') required this.exchangeRate,
    @JsonKey(name: 'conversion_type') required this.conversionType,
    this.timestamp,
  }) : super._();

  factory _$ConversionResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ConversionResponseImplFromJson(json);

  @override
  @JsonKey(name: 'from_currency')
  final String fromCurrency;
  @override
  @JsonKey(name: 'to_currency')
  final String toCurrency;
  @override
  @JsonKey(name: 'send_amount')
  final double sendAmount;
  @override
  @JsonKey(name: 'receive_amount')
  final double receiveAmount;
  @override
  @JsonKey(name: 'exchange_rate')
  final double exchangeRate;
  @override
  @JsonKey(name: 'conversion_type')
  final ConversionType conversionType;
  @override
  final DateTime? timestamp;

  @override
  String toString() {
    return 'ConversionResponse(fromCurrency: $fromCurrency, toCurrency: $toCurrency, sendAmount: $sendAmount, receiveAmount: $receiveAmount, exchangeRate: $exchangeRate, conversionType: $conversionType, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConversionResponseImpl &&
            (identical(other.fromCurrency, fromCurrency) ||
                other.fromCurrency == fromCurrency) &&
            (identical(other.toCurrency, toCurrency) ||
                other.toCurrency == toCurrency) &&
            (identical(other.sendAmount, sendAmount) ||
                other.sendAmount == sendAmount) &&
            (identical(other.receiveAmount, receiveAmount) ||
                other.receiveAmount == receiveAmount) &&
            (identical(other.exchangeRate, exchangeRate) ||
                other.exchangeRate == exchangeRate) &&
            (identical(other.conversionType, conversionType) ||
                other.conversionType == conversionType) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    fromCurrency,
    toCurrency,
    sendAmount,
    receiveAmount,
    exchangeRate,
    conversionType,
    timestamp,
  );

  /// Create a copy of ConversionResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ConversionResponseImplCopyWith<_$ConversionResponseImpl> get copyWith =>
      __$$ConversionResponseImplCopyWithImpl<_$ConversionResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ConversionResponseImplToJson(this);
  }
}

abstract class _ConversionResponse extends ConversionResponse {
  const factory _ConversionResponse({
    @JsonKey(name: 'from_currency') required final String fromCurrency,
    @JsonKey(name: 'to_currency') required final String toCurrency,
    @JsonKey(name: 'send_amount') required final double sendAmount,
    @JsonKey(name: 'receive_amount') required final double receiveAmount,
    @JsonKey(name: 'exchange_rate') required final double exchangeRate,
    @JsonKey(name: 'conversion_type')
    required final ConversionType conversionType,
    final DateTime? timestamp,
  }) = _$ConversionResponseImpl;
  const _ConversionResponse._() : super._();

  factory _ConversionResponse.fromJson(Map<String, dynamic> json) =
      _$ConversionResponseImpl.fromJson;

  @override
  @JsonKey(name: 'from_currency')
  String get fromCurrency;
  @override
  @JsonKey(name: 'to_currency')
  String get toCurrency;
  @override
  @JsonKey(name: 'send_amount')
  double get sendAmount;
  @override
  @JsonKey(name: 'receive_amount')
  double get receiveAmount;
  @override
  @JsonKey(name: 'exchange_rate')
  double get exchangeRate;
  @override
  @JsonKey(name: 'conversion_type')
  ConversionType get conversionType;
  @override
  DateTime? get timestamp;

  /// Create a copy of ConversionResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ConversionResponseImplCopyWith<_$ConversionResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ExchangeRateInfo _$ExchangeRateInfoFromJson(Map<String, dynamic> json) {
  return _ExchangeRateInfo.fromJson(json);
}

/// @nodoc
mixin _$ExchangeRateInfo {
  @JsonKey(name: 'from_currency')
  String get fromCurrency => throw _privateConstructorUsedError;
  @JsonKey(name: 'to_currency')
  String get toCurrency => throw _privateConstructorUsedError;
  double get rate => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_updated')
  DateTime? get lastUpdated => throw _privateConstructorUsedError;

  /// Serializes this ExchangeRateInfo to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExchangeRateInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExchangeRateInfoCopyWith<ExchangeRateInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExchangeRateInfoCopyWith<$Res> {
  factory $ExchangeRateInfoCopyWith(
    ExchangeRateInfo value,
    $Res Function(ExchangeRateInfo) then,
  ) = _$ExchangeRateInfoCopyWithImpl<$Res, ExchangeRateInfo>;
  @useResult
  $Res call({
    @JsonKey(name: 'from_currency') String fromCurrency,
    @JsonKey(name: 'to_currency') String toCurrency,
    double rate,
    @JsonKey(name: 'last_updated') DateTime? lastUpdated,
  });
}

/// @nodoc
class _$ExchangeRateInfoCopyWithImpl<$Res, $Val extends ExchangeRateInfo>
    implements $ExchangeRateInfoCopyWith<$Res> {
  _$ExchangeRateInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExchangeRateInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fromCurrency = null,
    Object? toCurrency = null,
    Object? rate = null,
    Object? lastUpdated = freezed,
  }) {
    return _then(
      _value.copyWith(
            fromCurrency: null == fromCurrency
                ? _value.fromCurrency
                : fromCurrency // ignore: cast_nullable_to_non_nullable
                      as String,
            toCurrency: null == toCurrency
                ? _value.toCurrency
                : toCurrency // ignore: cast_nullable_to_non_nullable
                      as String,
            rate: null == rate
                ? _value.rate
                : rate // ignore: cast_nullable_to_non_nullable
                      as double,
            lastUpdated: freezed == lastUpdated
                ? _value.lastUpdated
                : lastUpdated // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ExchangeRateInfoImplCopyWith<$Res>
    implements $ExchangeRateInfoCopyWith<$Res> {
  factory _$$ExchangeRateInfoImplCopyWith(
    _$ExchangeRateInfoImpl value,
    $Res Function(_$ExchangeRateInfoImpl) then,
  ) = __$$ExchangeRateInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'from_currency') String fromCurrency,
    @JsonKey(name: 'to_currency') String toCurrency,
    double rate,
    @JsonKey(name: 'last_updated') DateTime? lastUpdated,
  });
}

/// @nodoc
class __$$ExchangeRateInfoImplCopyWithImpl<$Res>
    extends _$ExchangeRateInfoCopyWithImpl<$Res, _$ExchangeRateInfoImpl>
    implements _$$ExchangeRateInfoImplCopyWith<$Res> {
  __$$ExchangeRateInfoImplCopyWithImpl(
    _$ExchangeRateInfoImpl _value,
    $Res Function(_$ExchangeRateInfoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExchangeRateInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fromCurrency = null,
    Object? toCurrency = null,
    Object? rate = null,
    Object? lastUpdated = freezed,
  }) {
    return _then(
      _$ExchangeRateInfoImpl(
        fromCurrency: null == fromCurrency
            ? _value.fromCurrency
            : fromCurrency // ignore: cast_nullable_to_non_nullable
                  as String,
        toCurrency: null == toCurrency
            ? _value.toCurrency
            : toCurrency // ignore: cast_nullable_to_non_nullable
                  as String,
        rate: null == rate
            ? _value.rate
            : rate // ignore: cast_nullable_to_non_nullable
                  as double,
        lastUpdated: freezed == lastUpdated
            ? _value.lastUpdated
            : lastUpdated // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ExchangeRateInfoImpl implements _ExchangeRateInfo {
  const _$ExchangeRateInfoImpl({
    @JsonKey(name: 'from_currency') required this.fromCurrency,
    @JsonKey(name: 'to_currency') required this.toCurrency,
    required this.rate,
    @JsonKey(name: 'last_updated') this.lastUpdated,
  });

  factory _$ExchangeRateInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExchangeRateInfoImplFromJson(json);

  @override
  @JsonKey(name: 'from_currency')
  final String fromCurrency;
  @override
  @JsonKey(name: 'to_currency')
  final String toCurrency;
  @override
  final double rate;
  @override
  @JsonKey(name: 'last_updated')
  final DateTime? lastUpdated;

  @override
  String toString() {
    return 'ExchangeRateInfo(fromCurrency: $fromCurrency, toCurrency: $toCurrency, rate: $rate, lastUpdated: $lastUpdated)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExchangeRateInfoImpl &&
            (identical(other.fromCurrency, fromCurrency) ||
                other.fromCurrency == fromCurrency) &&
            (identical(other.toCurrency, toCurrency) ||
                other.toCurrency == toCurrency) &&
            (identical(other.rate, rate) || other.rate == rate) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, fromCurrency, toCurrency, rate, lastUpdated);

  /// Create a copy of ExchangeRateInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExchangeRateInfoImplCopyWith<_$ExchangeRateInfoImpl> get copyWith =>
      __$$ExchangeRateInfoImplCopyWithImpl<_$ExchangeRateInfoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ExchangeRateInfoImplToJson(this);
  }
}

abstract class _ExchangeRateInfo implements ExchangeRateInfo {
  const factory _ExchangeRateInfo({
    @JsonKey(name: 'from_currency') required final String fromCurrency,
    @JsonKey(name: 'to_currency') required final String toCurrency,
    required final double rate,
    @JsonKey(name: 'last_updated') final DateTime? lastUpdated,
  }) = _$ExchangeRateInfoImpl;

  factory _ExchangeRateInfo.fromJson(Map<String, dynamic> json) =
      _$ExchangeRateInfoImpl.fromJson;

  @override
  @JsonKey(name: 'from_currency')
  String get fromCurrency;
  @override
  @JsonKey(name: 'to_currency')
  String get toCurrency;
  @override
  double get rate;
  @override
  @JsonKey(name: 'last_updated')
  DateTime? get lastUpdated;

  /// Create a copy of ExchangeRateInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExchangeRateInfoImplCopyWith<_$ExchangeRateInfoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Transaction _$TransactionFromJson(Map<String, dynamic> json) {
  return _Transaction.fromJson(json);
}

/// @nodoc
mixin _$Transaction {
  String get id => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;
  TransactionStatus get status => throw _privateConstructorUsedError;
  String get reference => throw _privateConstructorUsedError;
  @JsonKey(name: 'sender_country')
  String get senderCountry => throw _privateConstructorUsedError;
  @JsonKey(name: 'sender_currency')
  String get senderCurrency => throw _privateConstructorUsedError;
  @JsonKey(name: 'sender_amount')
  int get senderAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'receiver_country')
  String get receiverCountry => throw _privateConstructorUsedError;
  @JsonKey(name: 'receiver_currency')
  String get receiverCurrency => throw _privateConstructorUsedError;
  @JsonKey(name: 'receiver_amount')
  int get receiverAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'conversion_rate')
  double get conversionRate => throw _privateConstructorUsedError;
  @JsonKey(name: 'payment_method')
  String get paymentMethod => throw _privateConstructorUsedError;
  @JsonKey(name: 'recipient_name')
  String get recipientName => throw _privateConstructorUsedError;
  @JsonKey(name: 'recipient_phone')
  String get recipientPhone => throw _privateConstructorUsedError;
  @JsonKey(name: 'receiving_method')
  String get receivingMethod => throw _privateConstructorUsedError;
  @JsonKey(name: 'include_fee')
  bool get includeFee => throw _privateConstructorUsedError;
  @JsonKey(name: 'fee_amount')
  int get feeAmount => throw _privateConstructorUsedError;

  /// Serializes this Transaction to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Transaction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransactionCopyWith<Transaction> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransactionCopyWith<$Res> {
  factory $TransactionCopyWith(
    Transaction value,
    $Res Function(Transaction) then,
  ) = _$TransactionCopyWithImpl<$Res, Transaction>;
  @useResult
  $Res call({
    String id,
    DateTime timestamp,
    TransactionStatus status,
    String reference,
    @JsonKey(name: 'sender_country') String senderCountry,
    @JsonKey(name: 'sender_currency') String senderCurrency,
    @JsonKey(name: 'sender_amount') int senderAmount,
    @JsonKey(name: 'receiver_country') String receiverCountry,
    @JsonKey(name: 'receiver_currency') String receiverCurrency,
    @JsonKey(name: 'receiver_amount') int receiverAmount,
    @JsonKey(name: 'conversion_rate') double conversionRate,
    @JsonKey(name: 'payment_method') String paymentMethod,
    @JsonKey(name: 'recipient_name') String recipientName,
    @JsonKey(name: 'recipient_phone') String recipientPhone,
    @JsonKey(name: 'receiving_method') String receivingMethod,
    @JsonKey(name: 'include_fee') bool includeFee,
    @JsonKey(name: 'fee_amount') int feeAmount,
  });
}

/// @nodoc
class _$TransactionCopyWithImpl<$Res, $Val extends Transaction>
    implements $TransactionCopyWith<$Res> {
  _$TransactionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Transaction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? timestamp = null,
    Object? status = null,
    Object? reference = null,
    Object? senderCountry = null,
    Object? senderCurrency = null,
    Object? senderAmount = null,
    Object? receiverCountry = null,
    Object? receiverCurrency = null,
    Object? receiverAmount = null,
    Object? conversionRate = null,
    Object? paymentMethod = null,
    Object? recipientName = null,
    Object? recipientPhone = null,
    Object? receivingMethod = null,
    Object? includeFee = null,
    Object? feeAmount = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            timestamp: null == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as TransactionStatus,
            reference: null == reference
                ? _value.reference
                : reference // ignore: cast_nullable_to_non_nullable
                      as String,
            senderCountry: null == senderCountry
                ? _value.senderCountry
                : senderCountry // ignore: cast_nullable_to_non_nullable
                      as String,
            senderCurrency: null == senderCurrency
                ? _value.senderCurrency
                : senderCurrency // ignore: cast_nullable_to_non_nullable
                      as String,
            senderAmount: null == senderAmount
                ? _value.senderAmount
                : senderAmount // ignore: cast_nullable_to_non_nullable
                      as int,
            receiverCountry: null == receiverCountry
                ? _value.receiverCountry
                : receiverCountry // ignore: cast_nullable_to_non_nullable
                      as String,
            receiverCurrency: null == receiverCurrency
                ? _value.receiverCurrency
                : receiverCurrency // ignore: cast_nullable_to_non_nullable
                      as String,
            receiverAmount: null == receiverAmount
                ? _value.receiverAmount
                : receiverAmount // ignore: cast_nullable_to_non_nullable
                      as int,
            conversionRate: null == conversionRate
                ? _value.conversionRate
                : conversionRate // ignore: cast_nullable_to_non_nullable
                      as double,
            paymentMethod: null == paymentMethod
                ? _value.paymentMethod
                : paymentMethod // ignore: cast_nullable_to_non_nullable
                      as String,
            recipientName: null == recipientName
                ? _value.recipientName
                : recipientName // ignore: cast_nullable_to_non_nullable
                      as String,
            recipientPhone: null == recipientPhone
                ? _value.recipientPhone
                : recipientPhone // ignore: cast_nullable_to_non_nullable
                      as String,
            receivingMethod: null == receivingMethod
                ? _value.receivingMethod
                : receivingMethod // ignore: cast_nullable_to_non_nullable
                      as String,
            includeFee: null == includeFee
                ? _value.includeFee
                : includeFee // ignore: cast_nullable_to_non_nullable
                      as bool,
            feeAmount: null == feeAmount
                ? _value.feeAmount
                : feeAmount // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TransactionImplCopyWith<$Res>
    implements $TransactionCopyWith<$Res> {
  factory _$$TransactionImplCopyWith(
    _$TransactionImpl value,
    $Res Function(_$TransactionImpl) then,
  ) = __$$TransactionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    DateTime timestamp,
    TransactionStatus status,
    String reference,
    @JsonKey(name: 'sender_country') String senderCountry,
    @JsonKey(name: 'sender_currency') String senderCurrency,
    @JsonKey(name: 'sender_amount') int senderAmount,
    @JsonKey(name: 'receiver_country') String receiverCountry,
    @JsonKey(name: 'receiver_currency') String receiverCurrency,
    @JsonKey(name: 'receiver_amount') int receiverAmount,
    @JsonKey(name: 'conversion_rate') double conversionRate,
    @JsonKey(name: 'payment_method') String paymentMethod,
    @JsonKey(name: 'recipient_name') String recipientName,
    @JsonKey(name: 'recipient_phone') String recipientPhone,
    @JsonKey(name: 'receiving_method') String receivingMethod,
    @JsonKey(name: 'include_fee') bool includeFee,
    @JsonKey(name: 'fee_amount') int feeAmount,
  });
}

/// @nodoc
class __$$TransactionImplCopyWithImpl<$Res>
    extends _$TransactionCopyWithImpl<$Res, _$TransactionImpl>
    implements _$$TransactionImplCopyWith<$Res> {
  __$$TransactionImplCopyWithImpl(
    _$TransactionImpl _value,
    $Res Function(_$TransactionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Transaction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? timestamp = null,
    Object? status = null,
    Object? reference = null,
    Object? senderCountry = null,
    Object? senderCurrency = null,
    Object? senderAmount = null,
    Object? receiverCountry = null,
    Object? receiverCurrency = null,
    Object? receiverAmount = null,
    Object? conversionRate = null,
    Object? paymentMethod = null,
    Object? recipientName = null,
    Object? recipientPhone = null,
    Object? receivingMethod = null,
    Object? includeFee = null,
    Object? feeAmount = null,
  }) {
    return _then(
      _$TransactionImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        timestamp: null == timestamp
            ? _value.timestamp
            : timestamp // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as TransactionStatus,
        reference: null == reference
            ? _value.reference
            : reference // ignore: cast_nullable_to_non_nullable
                  as String,
        senderCountry: null == senderCountry
            ? _value.senderCountry
            : senderCountry // ignore: cast_nullable_to_non_nullable
                  as String,
        senderCurrency: null == senderCurrency
            ? _value.senderCurrency
            : senderCurrency // ignore: cast_nullable_to_non_nullable
                  as String,
        senderAmount: null == senderAmount
            ? _value.senderAmount
            : senderAmount // ignore: cast_nullable_to_non_nullable
                  as int,
        receiverCountry: null == receiverCountry
            ? _value.receiverCountry
            : receiverCountry // ignore: cast_nullable_to_non_nullable
                  as String,
        receiverCurrency: null == receiverCurrency
            ? _value.receiverCurrency
            : receiverCurrency // ignore: cast_nullable_to_non_nullable
                  as String,
        receiverAmount: null == receiverAmount
            ? _value.receiverAmount
            : receiverAmount // ignore: cast_nullable_to_non_nullable
                  as int,
        conversionRate: null == conversionRate
            ? _value.conversionRate
            : conversionRate // ignore: cast_nullable_to_non_nullable
                  as double,
        paymentMethod: null == paymentMethod
            ? _value.paymentMethod
            : paymentMethod // ignore: cast_nullable_to_non_nullable
                  as String,
        recipientName: null == recipientName
            ? _value.recipientName
            : recipientName // ignore: cast_nullable_to_non_nullable
                  as String,
        recipientPhone: null == recipientPhone
            ? _value.recipientPhone
            : recipientPhone // ignore: cast_nullable_to_non_nullable
                  as String,
        receivingMethod: null == receivingMethod
            ? _value.receivingMethod
            : receivingMethod // ignore: cast_nullable_to_non_nullable
                  as String,
        includeFee: null == includeFee
            ? _value.includeFee
            : includeFee // ignore: cast_nullable_to_non_nullable
                  as bool,
        feeAmount: null == feeAmount
            ? _value.feeAmount
            : feeAmount // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TransactionImpl extends _Transaction {
  const _$TransactionImpl({
    required this.id,
    required this.timestamp,
    required this.status,
    required this.reference,
    @JsonKey(name: 'sender_country') required this.senderCountry,
    @JsonKey(name: 'sender_currency') required this.senderCurrency,
    @JsonKey(name: 'sender_amount') required this.senderAmount,
    @JsonKey(name: 'receiver_country') required this.receiverCountry,
    @JsonKey(name: 'receiver_currency') required this.receiverCurrency,
    @JsonKey(name: 'receiver_amount') required this.receiverAmount,
    @JsonKey(name: 'conversion_rate') required this.conversionRate,
    @JsonKey(name: 'payment_method') required this.paymentMethod,
    @JsonKey(name: 'recipient_name') required this.recipientName,
    @JsonKey(name: 'recipient_phone') required this.recipientPhone,
    @JsonKey(name: 'receiving_method') required this.receivingMethod,
    @JsonKey(name: 'include_fee') required this.includeFee,
    @JsonKey(name: 'fee_amount') required this.feeAmount,
  }) : super._();

  factory _$TransactionImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransactionImplFromJson(json);

  @override
  final String id;
  @override
  final DateTime timestamp;
  @override
  final TransactionStatus status;
  @override
  final String reference;
  @override
  @JsonKey(name: 'sender_country')
  final String senderCountry;
  @override
  @JsonKey(name: 'sender_currency')
  final String senderCurrency;
  @override
  @JsonKey(name: 'sender_amount')
  final int senderAmount;
  @override
  @JsonKey(name: 'receiver_country')
  final String receiverCountry;
  @override
  @JsonKey(name: 'receiver_currency')
  final String receiverCurrency;
  @override
  @JsonKey(name: 'receiver_amount')
  final int receiverAmount;
  @override
  @JsonKey(name: 'conversion_rate')
  final double conversionRate;
  @override
  @JsonKey(name: 'payment_method')
  final String paymentMethod;
  @override
  @JsonKey(name: 'recipient_name')
  final String recipientName;
  @override
  @JsonKey(name: 'recipient_phone')
  final String recipientPhone;
  @override
  @JsonKey(name: 'receiving_method')
  final String receivingMethod;
  @override
  @JsonKey(name: 'include_fee')
  final bool includeFee;
  @override
  @JsonKey(name: 'fee_amount')
  final int feeAmount;

  @override
  String toString() {
    return 'Transaction(id: $id, timestamp: $timestamp, status: $status, reference: $reference, senderCountry: $senderCountry, senderCurrency: $senderCurrency, senderAmount: $senderAmount, receiverCountry: $receiverCountry, receiverCurrency: $receiverCurrency, receiverAmount: $receiverAmount, conversionRate: $conversionRate, paymentMethod: $paymentMethod, recipientName: $recipientName, recipientPhone: $recipientPhone, receivingMethod: $receivingMethod, includeFee: $includeFee, feeAmount: $feeAmount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.reference, reference) ||
                other.reference == reference) &&
            (identical(other.senderCountry, senderCountry) ||
                other.senderCountry == senderCountry) &&
            (identical(other.senderCurrency, senderCurrency) ||
                other.senderCurrency == senderCurrency) &&
            (identical(other.senderAmount, senderAmount) ||
                other.senderAmount == senderAmount) &&
            (identical(other.receiverCountry, receiverCountry) ||
                other.receiverCountry == receiverCountry) &&
            (identical(other.receiverCurrency, receiverCurrency) ||
                other.receiverCurrency == receiverCurrency) &&
            (identical(other.receiverAmount, receiverAmount) ||
                other.receiverAmount == receiverAmount) &&
            (identical(other.conversionRate, conversionRate) ||
                other.conversionRate == conversionRate) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.recipientName, recipientName) ||
                other.recipientName == recipientName) &&
            (identical(other.recipientPhone, recipientPhone) ||
                other.recipientPhone == recipientPhone) &&
            (identical(other.receivingMethod, receivingMethod) ||
                other.receivingMethod == receivingMethod) &&
            (identical(other.includeFee, includeFee) ||
                other.includeFee == includeFee) &&
            (identical(other.feeAmount, feeAmount) ||
                other.feeAmount == feeAmount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    timestamp,
    status,
    reference,
    senderCountry,
    senderCurrency,
    senderAmount,
    receiverCountry,
    receiverCurrency,
    receiverAmount,
    conversionRate,
    paymentMethod,
    recipientName,
    recipientPhone,
    receivingMethod,
    includeFee,
    feeAmount,
  );

  /// Create a copy of Transaction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransactionImplCopyWith<_$TransactionImpl> get copyWith =>
      __$$TransactionImplCopyWithImpl<_$TransactionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransactionImplToJson(this);
  }
}

abstract class _Transaction extends Transaction {
  const factory _Transaction({
    required final String id,
    required final DateTime timestamp,
    required final TransactionStatus status,
    required final String reference,
    @JsonKey(name: 'sender_country') required final String senderCountry,
    @JsonKey(name: 'sender_currency') required final String senderCurrency,
    @JsonKey(name: 'sender_amount') required final int senderAmount,
    @JsonKey(name: 'receiver_country') required final String receiverCountry,
    @JsonKey(name: 'receiver_currency') required final String receiverCurrency,
    @JsonKey(name: 'receiver_amount') required final int receiverAmount,
    @JsonKey(name: 'conversion_rate') required final double conversionRate,
    @JsonKey(name: 'payment_method') required final String paymentMethod,
    @JsonKey(name: 'recipient_name') required final String recipientName,
    @JsonKey(name: 'recipient_phone') required final String recipientPhone,
    @JsonKey(name: 'receiving_method') required final String receivingMethod,
    @JsonKey(name: 'include_fee') required final bool includeFee,
    @JsonKey(name: 'fee_amount') required final int feeAmount,
  }) = _$TransactionImpl;
  const _Transaction._() : super._();

  factory _Transaction.fromJson(Map<String, dynamic> json) =
      _$TransactionImpl.fromJson;

  @override
  String get id;
  @override
  DateTime get timestamp;
  @override
  TransactionStatus get status;
  @override
  String get reference;
  @override
  @JsonKey(name: 'sender_country')
  String get senderCountry;
  @override
  @JsonKey(name: 'sender_currency')
  String get senderCurrency;
  @override
  @JsonKey(name: 'sender_amount')
  int get senderAmount;
  @override
  @JsonKey(name: 'receiver_country')
  String get receiverCountry;
  @override
  @JsonKey(name: 'receiver_currency')
  String get receiverCurrency;
  @override
  @JsonKey(name: 'receiver_amount')
  int get receiverAmount;
  @override
  @JsonKey(name: 'conversion_rate')
  double get conversionRate;
  @override
  @JsonKey(name: 'payment_method')
  String get paymentMethod;
  @override
  @JsonKey(name: 'recipient_name')
  String get recipientName;
  @override
  @JsonKey(name: 'recipient_phone')
  String get recipientPhone;
  @override
  @JsonKey(name: 'receiving_method')
  String get receivingMethod;
  @override
  @JsonKey(name: 'include_fee')
  bool get includeFee;
  @override
  @JsonKey(name: 'fee_amount')
  int get feeAmount;

  /// Create a copy of Transaction
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransactionImplCopyWith<_$TransactionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TransactionCreate _$TransactionCreateFromJson(Map<String, dynamic> json) {
  return _TransactionCreate.fromJson(json);
}

/// @nodoc
mixin _$TransactionCreate {
  @JsonKey(name: 'sender_country')
  String get senderCountry => throw _privateConstructorUsedError;
  @JsonKey(name: 'sender_currency')
  String get senderCurrency => throw _privateConstructorUsedError;
  @JsonKey(name: 'sender_amount')
  int get senderAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'receiver_country')
  String get receiverCountry => throw _privateConstructorUsedError;
  @JsonKey(name: 'receiver_currency')
  String get receiverCurrency => throw _privateConstructorUsedError;
  @JsonKey(name: 'receiver_amount')
  int get receiverAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'conversion_rate')
  double get conversionRate => throw _privateConstructorUsedError;
  @JsonKey(name: 'payment_method')
  String get paymentMethod => throw _privateConstructorUsedError;
  @JsonKey(name: 'recipient_name')
  String get recipientName => throw _privateConstructorUsedError;
  @JsonKey(name: 'recipient_phone')
  String get recipientPhone => throw _privateConstructorUsedError;
  @JsonKey(name: 'receiving_method')
  String get receivingMethod => throw _privateConstructorUsedError;
  @JsonKey(name: 'include_fee')
  bool get includeFee => throw _privateConstructorUsedError;
  @JsonKey(name: 'fee_amount')
  int get feeAmount => throw _privateConstructorUsedError;

  /// Serializes this TransactionCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TransactionCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransactionCreateCopyWith<TransactionCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransactionCreateCopyWith<$Res> {
  factory $TransactionCreateCopyWith(
    TransactionCreate value,
    $Res Function(TransactionCreate) then,
  ) = _$TransactionCreateCopyWithImpl<$Res, TransactionCreate>;
  @useResult
  $Res call({
    @JsonKey(name: 'sender_country') String senderCountry,
    @JsonKey(name: 'sender_currency') String senderCurrency,
    @JsonKey(name: 'sender_amount') int senderAmount,
    @JsonKey(name: 'receiver_country') String receiverCountry,
    @JsonKey(name: 'receiver_currency') String receiverCurrency,
    @JsonKey(name: 'receiver_amount') int receiverAmount,
    @JsonKey(name: 'conversion_rate') double conversionRate,
    @JsonKey(name: 'payment_method') String paymentMethod,
    @JsonKey(name: 'recipient_name') String recipientName,
    @JsonKey(name: 'recipient_phone') String recipientPhone,
    @JsonKey(name: 'receiving_method') String receivingMethod,
    @JsonKey(name: 'include_fee') bool includeFee,
    @JsonKey(name: 'fee_amount') int feeAmount,
  });
}

/// @nodoc
class _$TransactionCreateCopyWithImpl<$Res, $Val extends TransactionCreate>
    implements $TransactionCreateCopyWith<$Res> {
  _$TransactionCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransactionCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? senderCountry = null,
    Object? senderCurrency = null,
    Object? senderAmount = null,
    Object? receiverCountry = null,
    Object? receiverCurrency = null,
    Object? receiverAmount = null,
    Object? conversionRate = null,
    Object? paymentMethod = null,
    Object? recipientName = null,
    Object? recipientPhone = null,
    Object? receivingMethod = null,
    Object? includeFee = null,
    Object? feeAmount = null,
  }) {
    return _then(
      _value.copyWith(
            senderCountry: null == senderCountry
                ? _value.senderCountry
                : senderCountry // ignore: cast_nullable_to_non_nullable
                      as String,
            senderCurrency: null == senderCurrency
                ? _value.senderCurrency
                : senderCurrency // ignore: cast_nullable_to_non_nullable
                      as String,
            senderAmount: null == senderAmount
                ? _value.senderAmount
                : senderAmount // ignore: cast_nullable_to_non_nullable
                      as int,
            receiverCountry: null == receiverCountry
                ? _value.receiverCountry
                : receiverCountry // ignore: cast_nullable_to_non_nullable
                      as String,
            receiverCurrency: null == receiverCurrency
                ? _value.receiverCurrency
                : receiverCurrency // ignore: cast_nullable_to_non_nullable
                      as String,
            receiverAmount: null == receiverAmount
                ? _value.receiverAmount
                : receiverAmount // ignore: cast_nullable_to_non_nullable
                      as int,
            conversionRate: null == conversionRate
                ? _value.conversionRate
                : conversionRate // ignore: cast_nullable_to_non_nullable
                      as double,
            paymentMethod: null == paymentMethod
                ? _value.paymentMethod
                : paymentMethod // ignore: cast_nullable_to_non_nullable
                      as String,
            recipientName: null == recipientName
                ? _value.recipientName
                : recipientName // ignore: cast_nullable_to_non_nullable
                      as String,
            recipientPhone: null == recipientPhone
                ? _value.recipientPhone
                : recipientPhone // ignore: cast_nullable_to_non_nullable
                      as String,
            receivingMethod: null == receivingMethod
                ? _value.receivingMethod
                : receivingMethod // ignore: cast_nullable_to_non_nullable
                      as String,
            includeFee: null == includeFee
                ? _value.includeFee
                : includeFee // ignore: cast_nullable_to_non_nullable
                      as bool,
            feeAmount: null == feeAmount
                ? _value.feeAmount
                : feeAmount // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TransactionCreateImplCopyWith<$Res>
    implements $TransactionCreateCopyWith<$Res> {
  factory _$$TransactionCreateImplCopyWith(
    _$TransactionCreateImpl value,
    $Res Function(_$TransactionCreateImpl) then,
  ) = __$$TransactionCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'sender_country') String senderCountry,
    @JsonKey(name: 'sender_currency') String senderCurrency,
    @JsonKey(name: 'sender_amount') int senderAmount,
    @JsonKey(name: 'receiver_country') String receiverCountry,
    @JsonKey(name: 'receiver_currency') String receiverCurrency,
    @JsonKey(name: 'receiver_amount') int receiverAmount,
    @JsonKey(name: 'conversion_rate') double conversionRate,
    @JsonKey(name: 'payment_method') String paymentMethod,
    @JsonKey(name: 'recipient_name') String recipientName,
    @JsonKey(name: 'recipient_phone') String recipientPhone,
    @JsonKey(name: 'receiving_method') String receivingMethod,
    @JsonKey(name: 'include_fee') bool includeFee,
    @JsonKey(name: 'fee_amount') int feeAmount,
  });
}

/// @nodoc
class __$$TransactionCreateImplCopyWithImpl<$Res>
    extends _$TransactionCreateCopyWithImpl<$Res, _$TransactionCreateImpl>
    implements _$$TransactionCreateImplCopyWith<$Res> {
  __$$TransactionCreateImplCopyWithImpl(
    _$TransactionCreateImpl _value,
    $Res Function(_$TransactionCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransactionCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? senderCountry = null,
    Object? senderCurrency = null,
    Object? senderAmount = null,
    Object? receiverCountry = null,
    Object? receiverCurrency = null,
    Object? receiverAmount = null,
    Object? conversionRate = null,
    Object? paymentMethod = null,
    Object? recipientName = null,
    Object? recipientPhone = null,
    Object? receivingMethod = null,
    Object? includeFee = null,
    Object? feeAmount = null,
  }) {
    return _then(
      _$TransactionCreateImpl(
        senderCountry: null == senderCountry
            ? _value.senderCountry
            : senderCountry // ignore: cast_nullable_to_non_nullable
                  as String,
        senderCurrency: null == senderCurrency
            ? _value.senderCurrency
            : senderCurrency // ignore: cast_nullable_to_non_nullable
                  as String,
        senderAmount: null == senderAmount
            ? _value.senderAmount
            : senderAmount // ignore: cast_nullable_to_non_nullable
                  as int,
        receiverCountry: null == receiverCountry
            ? _value.receiverCountry
            : receiverCountry // ignore: cast_nullable_to_non_nullable
                  as String,
        receiverCurrency: null == receiverCurrency
            ? _value.receiverCurrency
            : receiverCurrency // ignore: cast_nullable_to_non_nullable
                  as String,
        receiverAmount: null == receiverAmount
            ? _value.receiverAmount
            : receiverAmount // ignore: cast_nullable_to_non_nullable
                  as int,
        conversionRate: null == conversionRate
            ? _value.conversionRate
            : conversionRate // ignore: cast_nullable_to_non_nullable
                  as double,
        paymentMethod: null == paymentMethod
            ? _value.paymentMethod
            : paymentMethod // ignore: cast_nullable_to_non_nullable
                  as String,
        recipientName: null == recipientName
            ? _value.recipientName
            : recipientName // ignore: cast_nullable_to_non_nullable
                  as String,
        recipientPhone: null == recipientPhone
            ? _value.recipientPhone
            : recipientPhone // ignore: cast_nullable_to_non_nullable
                  as String,
        receivingMethod: null == receivingMethod
            ? _value.receivingMethod
            : receivingMethod // ignore: cast_nullable_to_non_nullable
                  as String,
        includeFee: null == includeFee
            ? _value.includeFee
            : includeFee // ignore: cast_nullable_to_non_nullable
                  as bool,
        feeAmount: null == feeAmount
            ? _value.feeAmount
            : feeAmount // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TransactionCreateImpl implements _TransactionCreate {
  const _$TransactionCreateImpl({
    @JsonKey(name: 'sender_country') required this.senderCountry,
    @JsonKey(name: 'sender_currency') required this.senderCurrency,
    @JsonKey(name: 'sender_amount') required this.senderAmount,
    @JsonKey(name: 'receiver_country') required this.receiverCountry,
    @JsonKey(name: 'receiver_currency') required this.receiverCurrency,
    @JsonKey(name: 'receiver_amount') required this.receiverAmount,
    @JsonKey(name: 'conversion_rate') required this.conversionRate,
    @JsonKey(name: 'payment_method') required this.paymentMethod,
    @JsonKey(name: 'recipient_name') required this.recipientName,
    @JsonKey(name: 'recipient_phone') required this.recipientPhone,
    @JsonKey(name: 'receiving_method') required this.receivingMethod,
    @JsonKey(name: 'include_fee') this.includeFee = false,
    @JsonKey(name: 'fee_amount') this.feeAmount = 0,
  });

  factory _$TransactionCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransactionCreateImplFromJson(json);

  @override
  @JsonKey(name: 'sender_country')
  final String senderCountry;
  @override
  @JsonKey(name: 'sender_currency')
  final String senderCurrency;
  @override
  @JsonKey(name: 'sender_amount')
  final int senderAmount;
  @override
  @JsonKey(name: 'receiver_country')
  final String receiverCountry;
  @override
  @JsonKey(name: 'receiver_currency')
  final String receiverCurrency;
  @override
  @JsonKey(name: 'receiver_amount')
  final int receiverAmount;
  @override
  @JsonKey(name: 'conversion_rate')
  final double conversionRate;
  @override
  @JsonKey(name: 'payment_method')
  final String paymentMethod;
  @override
  @JsonKey(name: 'recipient_name')
  final String recipientName;
  @override
  @JsonKey(name: 'recipient_phone')
  final String recipientPhone;
  @override
  @JsonKey(name: 'receiving_method')
  final String receivingMethod;
  @override
  @JsonKey(name: 'include_fee')
  final bool includeFee;
  @override
  @JsonKey(name: 'fee_amount')
  final int feeAmount;

  @override
  String toString() {
    return 'TransactionCreate(senderCountry: $senderCountry, senderCurrency: $senderCurrency, senderAmount: $senderAmount, receiverCountry: $receiverCountry, receiverCurrency: $receiverCurrency, receiverAmount: $receiverAmount, conversionRate: $conversionRate, paymentMethod: $paymentMethod, recipientName: $recipientName, recipientPhone: $recipientPhone, receivingMethod: $receivingMethod, includeFee: $includeFee, feeAmount: $feeAmount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionCreateImpl &&
            (identical(other.senderCountry, senderCountry) ||
                other.senderCountry == senderCountry) &&
            (identical(other.senderCurrency, senderCurrency) ||
                other.senderCurrency == senderCurrency) &&
            (identical(other.senderAmount, senderAmount) ||
                other.senderAmount == senderAmount) &&
            (identical(other.receiverCountry, receiverCountry) ||
                other.receiverCountry == receiverCountry) &&
            (identical(other.receiverCurrency, receiverCurrency) ||
                other.receiverCurrency == receiverCurrency) &&
            (identical(other.receiverAmount, receiverAmount) ||
                other.receiverAmount == receiverAmount) &&
            (identical(other.conversionRate, conversionRate) ||
                other.conversionRate == conversionRate) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.recipientName, recipientName) ||
                other.recipientName == recipientName) &&
            (identical(other.recipientPhone, recipientPhone) ||
                other.recipientPhone == recipientPhone) &&
            (identical(other.receivingMethod, receivingMethod) ||
                other.receivingMethod == receivingMethod) &&
            (identical(other.includeFee, includeFee) ||
                other.includeFee == includeFee) &&
            (identical(other.feeAmount, feeAmount) ||
                other.feeAmount == feeAmount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    senderCountry,
    senderCurrency,
    senderAmount,
    receiverCountry,
    receiverCurrency,
    receiverAmount,
    conversionRate,
    paymentMethod,
    recipientName,
    recipientPhone,
    receivingMethod,
    includeFee,
    feeAmount,
  );

  /// Create a copy of TransactionCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransactionCreateImplCopyWith<_$TransactionCreateImpl> get copyWith =>
      __$$TransactionCreateImplCopyWithImpl<_$TransactionCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TransactionCreateImplToJson(this);
  }
}

abstract class _TransactionCreate implements TransactionCreate {
  const factory _TransactionCreate({
    @JsonKey(name: 'sender_country') required final String senderCountry,
    @JsonKey(name: 'sender_currency') required final String senderCurrency,
    @JsonKey(name: 'sender_amount') required final int senderAmount,
    @JsonKey(name: 'receiver_country') required final String receiverCountry,
    @JsonKey(name: 'receiver_currency') required final String receiverCurrency,
    @JsonKey(name: 'receiver_amount') required final int receiverAmount,
    @JsonKey(name: 'conversion_rate') required final double conversionRate,
    @JsonKey(name: 'payment_method') required final String paymentMethod,
    @JsonKey(name: 'recipient_name') required final String recipientName,
    @JsonKey(name: 'recipient_phone') required final String recipientPhone,
    @JsonKey(name: 'receiving_method') required final String receivingMethod,
    @JsonKey(name: 'include_fee') final bool includeFee,
    @JsonKey(name: 'fee_amount') final int feeAmount,
  }) = _$TransactionCreateImpl;

  factory _TransactionCreate.fromJson(Map<String, dynamic> json) =
      _$TransactionCreateImpl.fromJson;

  @override
  @JsonKey(name: 'sender_country')
  String get senderCountry;
  @override
  @JsonKey(name: 'sender_currency')
  String get senderCurrency;
  @override
  @JsonKey(name: 'sender_amount')
  int get senderAmount;
  @override
  @JsonKey(name: 'receiver_country')
  String get receiverCountry;
  @override
  @JsonKey(name: 'receiver_currency')
  String get receiverCurrency;
  @override
  @JsonKey(name: 'receiver_amount')
  int get receiverAmount;
  @override
  @JsonKey(name: 'conversion_rate')
  double get conversionRate;
  @override
  @JsonKey(name: 'payment_method')
  String get paymentMethod;
  @override
  @JsonKey(name: 'recipient_name')
  String get recipientName;
  @override
  @JsonKey(name: 'recipient_phone')
  String get recipientPhone;
  @override
  @JsonKey(name: 'receiving_method')
  String get receivingMethod;
  @override
  @JsonKey(name: 'include_fee')
  bool get includeFee;
  @override
  @JsonKey(name: 'fee_amount')
  int get feeAmount;

  /// Create a copy of TransactionCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransactionCreateImplCopyWith<_$TransactionCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TransferQuote _$TransferQuoteFromJson(Map<String, dynamic> json) {
  return _TransferQuote.fromJson(json);
}

/// @nodoc
mixin _$TransferQuote {
  // Montants
  @JsonKey(name: 'sender_amount')
  double get senderAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'fee_amount')
  double get feeAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_to_pay')
  double get totalToPay => throw _privateConstructorUsedError;
  @JsonKey(name: 'receiver_amount')
  double get receiverAmount => throw _privateConstructorUsedError; // Taux de change
  @JsonKey(name: 'exchange_rate')
  double get exchangeRate => throw _privateConstructorUsedError; // Devises
  @JsonKey(name: 'from_currency_code')
  String get fromCurrencyCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'to_currency_code')
  String get toCurrencyCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'from_currency_symbol')
  String get fromCurrencySymbol => throw _privateConstructorUsedError;
  @JsonKey(name: 'to_currency_symbol')
  String get toCurrencySymbol => throw _privateConstructorUsedError; // Options
  @JsonKey(name: 'fee_included')
  bool get feeIncluded => throw _privateConstructorUsedError; // Informations additionnelles
  @JsonKey(name: 'estimated_delivery')
  String? get estimatedDelivery => throw _privateConstructorUsedError;

  /// Serializes this TransferQuote to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TransferQuote
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransferQuoteCopyWith<TransferQuote> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransferQuoteCopyWith<$Res> {
  factory $TransferQuoteCopyWith(
    TransferQuote value,
    $Res Function(TransferQuote) then,
  ) = _$TransferQuoteCopyWithImpl<$Res, TransferQuote>;
  @useResult
  $Res call({
    @JsonKey(name: 'sender_amount') double senderAmount,
    @JsonKey(name: 'fee_amount') double feeAmount,
    @JsonKey(name: 'total_to_pay') double totalToPay,
    @JsonKey(name: 'receiver_amount') double receiverAmount,
    @JsonKey(name: 'exchange_rate') double exchangeRate,
    @JsonKey(name: 'from_currency_code') String fromCurrencyCode,
    @JsonKey(name: 'to_currency_code') String toCurrencyCode,
    @JsonKey(name: 'from_currency_symbol') String fromCurrencySymbol,
    @JsonKey(name: 'to_currency_symbol') String toCurrencySymbol,
    @JsonKey(name: 'fee_included') bool feeIncluded,
    @JsonKey(name: 'estimated_delivery') String? estimatedDelivery,
  });
}

/// @nodoc
class _$TransferQuoteCopyWithImpl<$Res, $Val extends TransferQuote>
    implements $TransferQuoteCopyWith<$Res> {
  _$TransferQuoteCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransferQuote
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? senderAmount = null,
    Object? feeAmount = null,
    Object? totalToPay = null,
    Object? receiverAmount = null,
    Object? exchangeRate = null,
    Object? fromCurrencyCode = null,
    Object? toCurrencyCode = null,
    Object? fromCurrencySymbol = null,
    Object? toCurrencySymbol = null,
    Object? feeIncluded = null,
    Object? estimatedDelivery = freezed,
  }) {
    return _then(
      _value.copyWith(
            senderAmount: null == senderAmount
                ? _value.senderAmount
                : senderAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            feeAmount: null == feeAmount
                ? _value.feeAmount
                : feeAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            totalToPay: null == totalToPay
                ? _value.totalToPay
                : totalToPay // ignore: cast_nullable_to_non_nullable
                      as double,
            receiverAmount: null == receiverAmount
                ? _value.receiverAmount
                : receiverAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            exchangeRate: null == exchangeRate
                ? _value.exchangeRate
                : exchangeRate // ignore: cast_nullable_to_non_nullable
                      as double,
            fromCurrencyCode: null == fromCurrencyCode
                ? _value.fromCurrencyCode
                : fromCurrencyCode // ignore: cast_nullable_to_non_nullable
                      as String,
            toCurrencyCode: null == toCurrencyCode
                ? _value.toCurrencyCode
                : toCurrencyCode // ignore: cast_nullable_to_non_nullable
                      as String,
            fromCurrencySymbol: null == fromCurrencySymbol
                ? _value.fromCurrencySymbol
                : fromCurrencySymbol // ignore: cast_nullable_to_non_nullable
                      as String,
            toCurrencySymbol: null == toCurrencySymbol
                ? _value.toCurrencySymbol
                : toCurrencySymbol // ignore: cast_nullable_to_non_nullable
                      as String,
            feeIncluded: null == feeIncluded
                ? _value.feeIncluded
                : feeIncluded // ignore: cast_nullable_to_non_nullable
                      as bool,
            estimatedDelivery: freezed == estimatedDelivery
                ? _value.estimatedDelivery
                : estimatedDelivery // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TransferQuoteImplCopyWith<$Res>
    implements $TransferQuoteCopyWith<$Res> {
  factory _$$TransferQuoteImplCopyWith(
    _$TransferQuoteImpl value,
    $Res Function(_$TransferQuoteImpl) then,
  ) = __$$TransferQuoteImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'sender_amount') double senderAmount,
    @JsonKey(name: 'fee_amount') double feeAmount,
    @JsonKey(name: 'total_to_pay') double totalToPay,
    @JsonKey(name: 'receiver_amount') double receiverAmount,
    @JsonKey(name: 'exchange_rate') double exchangeRate,
    @JsonKey(name: 'from_currency_code') String fromCurrencyCode,
    @JsonKey(name: 'to_currency_code') String toCurrencyCode,
    @JsonKey(name: 'from_currency_symbol') String fromCurrencySymbol,
    @JsonKey(name: 'to_currency_symbol') String toCurrencySymbol,
    @JsonKey(name: 'fee_included') bool feeIncluded,
    @JsonKey(name: 'estimated_delivery') String? estimatedDelivery,
  });
}

/// @nodoc
class __$$TransferQuoteImplCopyWithImpl<$Res>
    extends _$TransferQuoteCopyWithImpl<$Res, _$TransferQuoteImpl>
    implements _$$TransferQuoteImplCopyWith<$Res> {
  __$$TransferQuoteImplCopyWithImpl(
    _$TransferQuoteImpl _value,
    $Res Function(_$TransferQuoteImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferQuote
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? senderAmount = null,
    Object? feeAmount = null,
    Object? totalToPay = null,
    Object? receiverAmount = null,
    Object? exchangeRate = null,
    Object? fromCurrencyCode = null,
    Object? toCurrencyCode = null,
    Object? fromCurrencySymbol = null,
    Object? toCurrencySymbol = null,
    Object? feeIncluded = null,
    Object? estimatedDelivery = freezed,
  }) {
    return _then(
      _$TransferQuoteImpl(
        senderAmount: null == senderAmount
            ? _value.senderAmount
            : senderAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        feeAmount: null == feeAmount
            ? _value.feeAmount
            : feeAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        totalToPay: null == totalToPay
            ? _value.totalToPay
            : totalToPay // ignore: cast_nullable_to_non_nullable
                  as double,
        receiverAmount: null == receiverAmount
            ? _value.receiverAmount
            : receiverAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        exchangeRate: null == exchangeRate
            ? _value.exchangeRate
            : exchangeRate // ignore: cast_nullable_to_non_nullable
                  as double,
        fromCurrencyCode: null == fromCurrencyCode
            ? _value.fromCurrencyCode
            : fromCurrencyCode // ignore: cast_nullable_to_non_nullable
                  as String,
        toCurrencyCode: null == toCurrencyCode
            ? _value.toCurrencyCode
            : toCurrencyCode // ignore: cast_nullable_to_non_nullable
                  as String,
        fromCurrencySymbol: null == fromCurrencySymbol
            ? _value.fromCurrencySymbol
            : fromCurrencySymbol // ignore: cast_nullable_to_non_nullable
                  as String,
        toCurrencySymbol: null == toCurrencySymbol
            ? _value.toCurrencySymbol
            : toCurrencySymbol // ignore: cast_nullable_to_non_nullable
                  as String,
        feeIncluded: null == feeIncluded
            ? _value.feeIncluded
            : feeIncluded // ignore: cast_nullable_to_non_nullable
                  as bool,
        estimatedDelivery: freezed == estimatedDelivery
            ? _value.estimatedDelivery
            : estimatedDelivery // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TransferQuoteImpl implements _TransferQuote {
  const _$TransferQuoteImpl({
    @JsonKey(name: 'sender_amount') required this.senderAmount,
    @JsonKey(name: 'fee_amount') required this.feeAmount,
    @JsonKey(name: 'total_to_pay') required this.totalToPay,
    @JsonKey(name: 'receiver_amount') required this.receiverAmount,
    @JsonKey(name: 'exchange_rate') required this.exchangeRate,
    @JsonKey(name: 'from_currency_code') required this.fromCurrencyCode,
    @JsonKey(name: 'to_currency_code') required this.toCurrencyCode,
    @JsonKey(name: 'from_currency_symbol') required this.fromCurrencySymbol,
    @JsonKey(name: 'to_currency_symbol') required this.toCurrencySymbol,
    @JsonKey(name: 'fee_included') required this.feeIncluded,
    @JsonKey(name: 'estimated_delivery') this.estimatedDelivery,
  });

  factory _$TransferQuoteImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransferQuoteImplFromJson(json);

  // Montants
  @override
  @JsonKey(name: 'sender_amount')
  final double senderAmount;
  @override
  @JsonKey(name: 'fee_amount')
  final double feeAmount;
  @override
  @JsonKey(name: 'total_to_pay')
  final double totalToPay;
  @override
  @JsonKey(name: 'receiver_amount')
  final double receiverAmount;
  // Taux de change
  @override
  @JsonKey(name: 'exchange_rate')
  final double exchangeRate;
  // Devises
  @override
  @JsonKey(name: 'from_currency_code')
  final String fromCurrencyCode;
  @override
  @JsonKey(name: 'to_currency_code')
  final String toCurrencyCode;
  @override
  @JsonKey(name: 'from_currency_symbol')
  final String fromCurrencySymbol;
  @override
  @JsonKey(name: 'to_currency_symbol')
  final String toCurrencySymbol;
  // Options
  @override
  @JsonKey(name: 'fee_included')
  final bool feeIncluded;
  // Informations additionnelles
  @override
  @JsonKey(name: 'estimated_delivery')
  final String? estimatedDelivery;

  @override
  String toString() {
    return 'TransferQuote(senderAmount: $senderAmount, feeAmount: $feeAmount, totalToPay: $totalToPay, receiverAmount: $receiverAmount, exchangeRate: $exchangeRate, fromCurrencyCode: $fromCurrencyCode, toCurrencyCode: $toCurrencyCode, fromCurrencySymbol: $fromCurrencySymbol, toCurrencySymbol: $toCurrencySymbol, feeIncluded: $feeIncluded, estimatedDelivery: $estimatedDelivery)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferQuoteImpl &&
            (identical(other.senderAmount, senderAmount) ||
                other.senderAmount == senderAmount) &&
            (identical(other.feeAmount, feeAmount) ||
                other.feeAmount == feeAmount) &&
            (identical(other.totalToPay, totalToPay) ||
                other.totalToPay == totalToPay) &&
            (identical(other.receiverAmount, receiverAmount) ||
                other.receiverAmount == receiverAmount) &&
            (identical(other.exchangeRate, exchangeRate) ||
                other.exchangeRate == exchangeRate) &&
            (identical(other.fromCurrencyCode, fromCurrencyCode) ||
                other.fromCurrencyCode == fromCurrencyCode) &&
            (identical(other.toCurrencyCode, toCurrencyCode) ||
                other.toCurrencyCode == toCurrencyCode) &&
            (identical(other.fromCurrencySymbol, fromCurrencySymbol) ||
                other.fromCurrencySymbol == fromCurrencySymbol) &&
            (identical(other.toCurrencySymbol, toCurrencySymbol) ||
                other.toCurrencySymbol == toCurrencySymbol) &&
            (identical(other.feeIncluded, feeIncluded) ||
                other.feeIncluded == feeIncluded) &&
            (identical(other.estimatedDelivery, estimatedDelivery) ||
                other.estimatedDelivery == estimatedDelivery));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    senderAmount,
    feeAmount,
    totalToPay,
    receiverAmount,
    exchangeRate,
    fromCurrencyCode,
    toCurrencyCode,
    fromCurrencySymbol,
    toCurrencySymbol,
    feeIncluded,
    estimatedDelivery,
  );

  /// Create a copy of TransferQuote
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransferQuoteImplCopyWith<_$TransferQuoteImpl> get copyWith =>
      __$$TransferQuoteImplCopyWithImpl<_$TransferQuoteImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransferQuoteImplToJson(this);
  }
}

abstract class _TransferQuote implements TransferQuote {
  const factory _TransferQuote({
    @JsonKey(name: 'sender_amount') required final double senderAmount,
    @JsonKey(name: 'fee_amount') required final double feeAmount,
    @JsonKey(name: 'total_to_pay') required final double totalToPay,
    @JsonKey(name: 'receiver_amount') required final double receiverAmount,
    @JsonKey(name: 'exchange_rate') required final double exchangeRate,
    @JsonKey(name: 'from_currency_code') required final String fromCurrencyCode,
    @JsonKey(name: 'to_currency_code') required final String toCurrencyCode,
    @JsonKey(name: 'from_currency_symbol')
    required final String fromCurrencySymbol,
    @JsonKey(name: 'to_currency_symbol') required final String toCurrencySymbol,
    @JsonKey(name: 'fee_included') required final bool feeIncluded,
    @JsonKey(name: 'estimated_delivery') final String? estimatedDelivery,
  }) = _$TransferQuoteImpl;

  factory _TransferQuote.fromJson(Map<String, dynamic> json) =
      _$TransferQuoteImpl.fromJson;

  // Montants
  @override
  @JsonKey(name: 'sender_amount')
  double get senderAmount;
  @override
  @JsonKey(name: 'fee_amount')
  double get feeAmount;
  @override
  @JsonKey(name: 'total_to_pay')
  double get totalToPay;
  @override
  @JsonKey(name: 'receiver_amount')
  double get receiverAmount; // Taux de change
  @override
  @JsonKey(name: 'exchange_rate')
  double get exchangeRate; // Devises
  @override
  @JsonKey(name: 'from_currency_code')
  String get fromCurrencyCode;
  @override
  @JsonKey(name: 'to_currency_code')
  String get toCurrencyCode;
  @override
  @JsonKey(name: 'from_currency_symbol')
  String get fromCurrencySymbol;
  @override
  @JsonKey(name: 'to_currency_symbol')
  String get toCurrencySymbol; // Options
  @override
  @JsonKey(name: 'fee_included')
  bool get feeIncluded; // Informations additionnelles
  @override
  @JsonKey(name: 'estimated_delivery')
  String? get estimatedDelivery;

  /// Create a copy of TransferQuote
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransferQuoteImplCopyWith<_$TransferQuoteImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TransferQuoteRequest _$TransferQuoteRequestFromJson(Map<String, dynamic> json) {
  return _TransferQuoteRequest.fromJson(json);
}

/// @nodoc
mixin _$TransferQuoteRequest {
  @JsonKey(name: 'from_country_id')
  String get fromCountryId => throw _privateConstructorUsedError;
  @JsonKey(name: 'to_country_id')
  String get toCountryId => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  @JsonKey(name: 'include_fee')
  bool get includeFee => throw _privateConstructorUsedError;

  /// Serializes this TransferQuoteRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TransferQuoteRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransferQuoteRequestCopyWith<TransferQuoteRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransferQuoteRequestCopyWith<$Res> {
  factory $TransferQuoteRequestCopyWith(
    TransferQuoteRequest value,
    $Res Function(TransferQuoteRequest) then,
  ) = _$TransferQuoteRequestCopyWithImpl<$Res, TransferQuoteRequest>;
  @useResult
  $Res call({
    @JsonKey(name: 'from_country_id') String fromCountryId,
    @JsonKey(name: 'to_country_id') String toCountryId,
    double amount,
    @JsonKey(name: 'include_fee') bool includeFee,
  });
}

/// @nodoc
class _$TransferQuoteRequestCopyWithImpl<
  $Res,
  $Val extends TransferQuoteRequest
>
    implements $TransferQuoteRequestCopyWith<$Res> {
  _$TransferQuoteRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransferQuoteRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fromCountryId = null,
    Object? toCountryId = null,
    Object? amount = null,
    Object? includeFee = null,
  }) {
    return _then(
      _value.copyWith(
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TransferQuoteRequestImplCopyWith<$Res>
    implements $TransferQuoteRequestCopyWith<$Res> {
  factory _$$TransferQuoteRequestImplCopyWith(
    _$TransferQuoteRequestImpl value,
    $Res Function(_$TransferQuoteRequestImpl) then,
  ) = __$$TransferQuoteRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'from_country_id') String fromCountryId,
    @JsonKey(name: 'to_country_id') String toCountryId,
    double amount,
    @JsonKey(name: 'include_fee') bool includeFee,
  });
}

/// @nodoc
class __$$TransferQuoteRequestImplCopyWithImpl<$Res>
    extends _$TransferQuoteRequestCopyWithImpl<$Res, _$TransferQuoteRequestImpl>
    implements _$$TransferQuoteRequestImplCopyWith<$Res> {
  __$$TransferQuoteRequestImplCopyWithImpl(
    _$TransferQuoteRequestImpl _value,
    $Res Function(_$TransferQuoteRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferQuoteRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fromCountryId = null,
    Object? toCountryId = null,
    Object? amount = null,
    Object? includeFee = null,
  }) {
    return _then(
      _$TransferQuoteRequestImpl(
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TransferQuoteRequestImpl implements _TransferQuoteRequest {
  const _$TransferQuoteRequestImpl({
    @JsonKey(name: 'from_country_id') required this.fromCountryId,
    @JsonKey(name: 'to_country_id') required this.toCountryId,
    required this.amount,
    @JsonKey(name: 'include_fee') required this.includeFee,
  });

  factory _$TransferQuoteRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransferQuoteRequestImplFromJson(json);

  @override
  @JsonKey(name: 'from_country_id')
  final String fromCountryId;
  @override
  @JsonKey(name: 'to_country_id')
  final String toCountryId;
  @override
  final double amount;
  @override
  @JsonKey(name: 'include_fee')
  final bool includeFee;

  @override
  String toString() {
    return 'TransferQuoteRequest(fromCountryId: $fromCountryId, toCountryId: $toCountryId, amount: $amount, includeFee: $includeFee)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferQuoteRequestImpl &&
            (identical(other.fromCountryId, fromCountryId) ||
                other.fromCountryId == fromCountryId) &&
            (identical(other.toCountryId, toCountryId) ||
                other.toCountryId == toCountryId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.includeFee, includeFee) ||
                other.includeFee == includeFee));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, fromCountryId, toCountryId, amount, includeFee);

  /// Create a copy of TransferQuoteRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransferQuoteRequestImplCopyWith<_$TransferQuoteRequestImpl>
  get copyWith =>
      __$$TransferQuoteRequestImplCopyWithImpl<_$TransferQuoteRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TransferQuoteRequestImplToJson(this);
  }
}

abstract class _TransferQuoteRequest implements TransferQuoteRequest {
  const factory _TransferQuoteRequest({
    @JsonKey(name: 'from_country_id') required final String fromCountryId,
    @JsonKey(name: 'to_country_id') required final String toCountryId,
    required final double amount,
    @JsonKey(name: 'include_fee') required final bool includeFee,
  }) = _$TransferQuoteRequestImpl;

  factory _TransferQuoteRequest.fromJson(Map<String, dynamic> json) =
      _$TransferQuoteRequestImpl.fromJson;

  @override
  @JsonKey(name: 'from_country_id')
  String get fromCountryId;
  @override
  @JsonKey(name: 'to_country_id')
  String get toCountryId;
  @override
  double get amount;
  @override
  @JsonKey(name: 'include_fee')
  bool get includeFee;

  /// Create a copy of TransferQuoteRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransferQuoteRequestImplCopyWith<_$TransferQuoteRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

TransferMethodsResponse _$TransferMethodsResponseFromJson(
  Map<String, dynamic> json,
) {
  return _TransferMethodsResponse.fromJson(json);
}

/// @nodoc
mixin _$TransferMethodsResponse {
  @JsonKey(name: 'payment_methods')
  List<PaymentType> get paymentMethods => throw _privateConstructorUsedError;
  @JsonKey(name: 'receiving_methods')
  List<ReceivingType> get receivingMethods =>
      throw _privateConstructorUsedError;

  /// Serializes this TransferMethodsResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TransferMethodsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransferMethodsResponseCopyWith<TransferMethodsResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransferMethodsResponseCopyWith<$Res> {
  factory $TransferMethodsResponseCopyWith(
    TransferMethodsResponse value,
    $Res Function(TransferMethodsResponse) then,
  ) = _$TransferMethodsResponseCopyWithImpl<$Res, TransferMethodsResponse>;
  @useResult
  $Res call({
    @JsonKey(name: 'payment_methods') List<PaymentType> paymentMethods,
    @JsonKey(name: 'receiving_methods') List<ReceivingType> receivingMethods,
  });
}

/// @nodoc
class _$TransferMethodsResponseCopyWithImpl<
  $Res,
  $Val extends TransferMethodsResponse
>
    implements $TransferMethodsResponseCopyWith<$Res> {
  _$TransferMethodsResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransferMethodsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? paymentMethods = null, Object? receivingMethods = null}) {
    return _then(
      _value.copyWith(
            paymentMethods: null == paymentMethods
                ? _value.paymentMethods
                : paymentMethods // ignore: cast_nullable_to_non_nullable
                      as List<PaymentType>,
            receivingMethods: null == receivingMethods
                ? _value.receivingMethods
                : receivingMethods // ignore: cast_nullable_to_non_nullable
                      as List<ReceivingType>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TransferMethodsResponseImplCopyWith<$Res>
    implements $TransferMethodsResponseCopyWith<$Res> {
  factory _$$TransferMethodsResponseImplCopyWith(
    _$TransferMethodsResponseImpl value,
    $Res Function(_$TransferMethodsResponseImpl) then,
  ) = __$$TransferMethodsResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'payment_methods') List<PaymentType> paymentMethods,
    @JsonKey(name: 'receiving_methods') List<ReceivingType> receivingMethods,
  });
}

/// @nodoc
class __$$TransferMethodsResponseImplCopyWithImpl<$Res>
    extends
        _$TransferMethodsResponseCopyWithImpl<
          $Res,
          _$TransferMethodsResponseImpl
        >
    implements _$$TransferMethodsResponseImplCopyWith<$Res> {
  __$$TransferMethodsResponseImplCopyWithImpl(
    _$TransferMethodsResponseImpl _value,
    $Res Function(_$TransferMethodsResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferMethodsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? paymentMethods = null, Object? receivingMethods = null}) {
    return _then(
      _$TransferMethodsResponseImpl(
        paymentMethods: null == paymentMethods
            ? _value._paymentMethods
            : paymentMethods // ignore: cast_nullable_to_non_nullable
                  as List<PaymentType>,
        receivingMethods: null == receivingMethods
            ? _value._receivingMethods
            : receivingMethods // ignore: cast_nullable_to_non_nullable
                  as List<ReceivingType>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TransferMethodsResponseImpl implements _TransferMethodsResponse {
  const _$TransferMethodsResponseImpl({
    @JsonKey(name: 'payment_methods')
    required final List<PaymentType> paymentMethods,
    @JsonKey(name: 'receiving_methods')
    required final List<ReceivingType> receivingMethods,
  }) : _paymentMethods = paymentMethods,
       _receivingMethods = receivingMethods;

  factory _$TransferMethodsResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransferMethodsResponseImplFromJson(json);

  final List<PaymentType> _paymentMethods;
  @override
  @JsonKey(name: 'payment_methods')
  List<PaymentType> get paymentMethods {
    if (_paymentMethods is EqualUnmodifiableListView) return _paymentMethods;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_paymentMethods);
  }

  final List<ReceivingType> _receivingMethods;
  @override
  @JsonKey(name: 'receiving_methods')
  List<ReceivingType> get receivingMethods {
    if (_receivingMethods is EqualUnmodifiableListView)
      return _receivingMethods;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_receivingMethods);
  }

  @override
  String toString() {
    return 'TransferMethodsResponse(paymentMethods: $paymentMethods, receivingMethods: $receivingMethods)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferMethodsResponseImpl &&
            const DeepCollectionEquality().equals(
              other._paymentMethods,
              _paymentMethods,
            ) &&
            const DeepCollectionEquality().equals(
              other._receivingMethods,
              _receivingMethods,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_paymentMethods),
    const DeepCollectionEquality().hash(_receivingMethods),
  );

  /// Create a copy of TransferMethodsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransferMethodsResponseImplCopyWith<_$TransferMethodsResponseImpl>
  get copyWith =>
      __$$TransferMethodsResponseImplCopyWithImpl<
        _$TransferMethodsResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransferMethodsResponseImplToJson(this);
  }
}

abstract class _TransferMethodsResponse implements TransferMethodsResponse {
  const factory _TransferMethodsResponse({
    @JsonKey(name: 'payment_methods')
    required final List<PaymentType> paymentMethods,
    @JsonKey(name: 'receiving_methods')
    required final List<ReceivingType> receivingMethods,
  }) = _$TransferMethodsResponseImpl;

  factory _TransferMethodsResponse.fromJson(Map<String, dynamic> json) =
      _$TransferMethodsResponseImpl.fromJson;

  @override
  @JsonKey(name: 'payment_methods')
  List<PaymentType> get paymentMethods;
  @override
  @JsonKey(name: 'receiving_methods')
  List<ReceivingType> get receivingMethods;

  /// Create a copy of TransferMethodsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransferMethodsResponseImplCopyWith<_$TransferMethodsResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

TransferPreviewRequest _$TransferPreviewRequestFromJson(
  Map<String, dynamic> json,
) {
  return _TransferPreviewRequest.fromJson(json);
}

/// @nodoc
mixin _$TransferPreviewRequest {
  @JsonKey(name: 'from_country_id')
  String get fromCountryId => throw _privateConstructorUsedError;
  @JsonKey(name: 'to_country_id')
  String get toCountryId => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  @JsonKey(name: 'include_fee')
  bool get includeFee => throw _privateConstructorUsedError;
  @JsonKey(name: 'payment_type_id')
  String get paymentTypeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'receiving_type_id')
  String get receivingTypeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'recipient_name')
  String get recipientName => throw _privateConstructorUsedError;
  @JsonKey(name: 'recipient_phone')
  String get recipientPhone => throw _privateConstructorUsedError;

  /// Serializes this TransferPreviewRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TransferPreviewRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransferPreviewRequestCopyWith<TransferPreviewRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransferPreviewRequestCopyWith<$Res> {
  factory $TransferPreviewRequestCopyWith(
    TransferPreviewRequest value,
    $Res Function(TransferPreviewRequest) then,
  ) = _$TransferPreviewRequestCopyWithImpl<$Res, TransferPreviewRequest>;
  @useResult
  $Res call({
    @JsonKey(name: 'from_country_id') String fromCountryId,
    @JsonKey(name: 'to_country_id') String toCountryId,
    double amount,
    @JsonKey(name: 'include_fee') bool includeFee,
    @JsonKey(name: 'payment_type_id') String paymentTypeId,
    @JsonKey(name: 'receiving_type_id') String receivingTypeId,
    @JsonKey(name: 'recipient_name') String recipientName,
    @JsonKey(name: 'recipient_phone') String recipientPhone,
  });
}

/// @nodoc
class _$TransferPreviewRequestCopyWithImpl<
  $Res,
  $Val extends TransferPreviewRequest
>
    implements $TransferPreviewRequestCopyWith<$Res> {
  _$TransferPreviewRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransferPreviewRequest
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
      _value.copyWith(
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TransferPreviewRequestImplCopyWith<$Res>
    implements $TransferPreviewRequestCopyWith<$Res> {
  factory _$$TransferPreviewRequestImplCopyWith(
    _$TransferPreviewRequestImpl value,
    $Res Function(_$TransferPreviewRequestImpl) then,
  ) = __$$TransferPreviewRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'from_country_id') String fromCountryId,
    @JsonKey(name: 'to_country_id') String toCountryId,
    double amount,
    @JsonKey(name: 'include_fee') bool includeFee,
    @JsonKey(name: 'payment_type_id') String paymentTypeId,
    @JsonKey(name: 'receiving_type_id') String receivingTypeId,
    @JsonKey(name: 'recipient_name') String recipientName,
    @JsonKey(name: 'recipient_phone') String recipientPhone,
  });
}

/// @nodoc
class __$$TransferPreviewRequestImplCopyWithImpl<$Res>
    extends
        _$TransferPreviewRequestCopyWithImpl<$Res, _$TransferPreviewRequestImpl>
    implements _$$TransferPreviewRequestImplCopyWith<$Res> {
  __$$TransferPreviewRequestImplCopyWithImpl(
    _$TransferPreviewRequestImpl _value,
    $Res Function(_$TransferPreviewRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferPreviewRequest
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
      _$TransferPreviewRequestImpl(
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
@JsonSerializable()
class _$TransferPreviewRequestImpl implements _TransferPreviewRequest {
  const _$TransferPreviewRequestImpl({
    @JsonKey(name: 'from_country_id') required this.fromCountryId,
    @JsonKey(name: 'to_country_id') required this.toCountryId,
    required this.amount,
    @JsonKey(name: 'include_fee') this.includeFee = false,
    @JsonKey(name: 'payment_type_id') required this.paymentTypeId,
    @JsonKey(name: 'receiving_type_id') required this.receivingTypeId,
    @JsonKey(name: 'recipient_name') required this.recipientName,
    @JsonKey(name: 'recipient_phone') required this.recipientPhone,
  });

  factory _$TransferPreviewRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransferPreviewRequestImplFromJson(json);

  @override
  @JsonKey(name: 'from_country_id')
  final String fromCountryId;
  @override
  @JsonKey(name: 'to_country_id')
  final String toCountryId;
  @override
  final double amount;
  @override
  @JsonKey(name: 'include_fee')
  final bool includeFee;
  @override
  @JsonKey(name: 'payment_type_id')
  final String paymentTypeId;
  @override
  @JsonKey(name: 'receiving_type_id')
  final String receivingTypeId;
  @override
  @JsonKey(name: 'recipient_name')
  final String recipientName;
  @override
  @JsonKey(name: 'recipient_phone')
  final String recipientPhone;

  @override
  String toString() {
    return 'TransferPreviewRequest(fromCountryId: $fromCountryId, toCountryId: $toCountryId, amount: $amount, includeFee: $includeFee, paymentTypeId: $paymentTypeId, receivingTypeId: $receivingTypeId, recipientName: $recipientName, recipientPhone: $recipientPhone)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferPreviewRequestImpl &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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

  /// Create a copy of TransferPreviewRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransferPreviewRequestImplCopyWith<_$TransferPreviewRequestImpl>
  get copyWith =>
      __$$TransferPreviewRequestImplCopyWithImpl<_$TransferPreviewRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TransferPreviewRequestImplToJson(this);
  }
}

abstract class _TransferPreviewRequest implements TransferPreviewRequest {
  const factory _TransferPreviewRequest({
    @JsonKey(name: 'from_country_id') required final String fromCountryId,
    @JsonKey(name: 'to_country_id') required final String toCountryId,
    required final double amount,
    @JsonKey(name: 'include_fee') final bool includeFee,
    @JsonKey(name: 'payment_type_id') required final String paymentTypeId,
    @JsonKey(name: 'receiving_type_id') required final String receivingTypeId,
    @JsonKey(name: 'recipient_name') required final String recipientName,
    @JsonKey(name: 'recipient_phone') required final String recipientPhone,
  }) = _$TransferPreviewRequestImpl;

  factory _TransferPreviewRequest.fromJson(Map<String, dynamic> json) =
      _$TransferPreviewRequestImpl.fromJson;

  @override
  @JsonKey(name: 'from_country_id')
  String get fromCountryId;
  @override
  @JsonKey(name: 'to_country_id')
  String get toCountryId;
  @override
  double get amount;
  @override
  @JsonKey(name: 'include_fee')
  bool get includeFee;
  @override
  @JsonKey(name: 'payment_type_id')
  String get paymentTypeId;
  @override
  @JsonKey(name: 'receiving_type_id')
  String get receivingTypeId;
  @override
  @JsonKey(name: 'recipient_name')
  String get recipientName;
  @override
  @JsonKey(name: 'recipient_phone')
  String get recipientPhone;

  /// Create a copy of TransferPreviewRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransferPreviewRequestImplCopyWith<_$TransferPreviewRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

TransferPreviewResponse _$TransferPreviewResponseFromJson(
  Map<String, dynamic> json,
) {
  return _TransferPreviewResponse.fromJson(json);
}

/// @nodoc
mixin _$TransferPreviewResponse {
  // Informations pays et devises - Source
  @JsonKey(name: 'from_country_id')
  String get fromCountryId => throw _privateConstructorUsedError;
  @JsonKey(name: 'from_country_name')
  String get fromCountryName => throw _privateConstructorUsedError;
  @JsonKey(name: 'from_currency')
  String get fromCurrency => throw _privateConstructorUsedError;
  @JsonKey(name: 'from_currency_symbol')
  String get fromCurrencySymbol => throw _privateConstructorUsedError; // Informations pays et devises - Destination
  @JsonKey(name: 'to_country_id')
  String get toCountryId => throw _privateConstructorUsedError;
  @JsonKey(name: 'to_country_name')
  String get toCountryName => throw _privateConstructorUsedError;
  @JsonKey(name: 'to_currency')
  String get toCurrency => throw _privateConstructorUsedError;
  @JsonKey(name: 'to_currency_symbol')
  String get toCurrencySymbol => throw _privateConstructorUsedError; // Montants calculés
  @JsonKey(name: 'sender_amount')
  double get senderAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'receiver_amount')
  double get receiverAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'exchange_rate')
  double get exchangeRate => throw _privateConstructorUsedError;
  @JsonKey(name: 'fee_value')
  double get feeValue => throw _privateConstructorUsedError;
  @JsonKey(name: 'fee_included')
  bool get feeIncluded => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_to_pay')
  double get totalToPay => throw _privateConstructorUsedError; // Informations destinataire
  @JsonKey(name: 'recipient_name')
  String get recipientName => throw _privateConstructorUsedError;
  @JsonKey(name: 'recipient_phone')
  String get recipientPhone => throw _privateConstructorUsedError; // Méthodes choisies
  @JsonKey(name: 'payment_method')
  String get paymentMethod => throw _privateConstructorUsedError;
  @JsonKey(name: 'receiving_method')
  String get receivingMethod => throw _privateConstructorUsedError;
  @JsonKey(name: 'payment_instructions')
  PaymentInstructions get paymentInstructions =>
      throw _privateConstructorUsedError; // Détail pour affichage
  Map<String, dynamic> get breakdown => throw _privateConstructorUsedError;

  /// Serializes this TransferPreviewResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TransferPreviewResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransferPreviewResponseCopyWith<TransferPreviewResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransferPreviewResponseCopyWith<$Res> {
  factory $TransferPreviewResponseCopyWith(
    TransferPreviewResponse value,
    $Res Function(TransferPreviewResponse) then,
  ) = _$TransferPreviewResponseCopyWithImpl<$Res, TransferPreviewResponse>;
  @useResult
  $Res call({
    @JsonKey(name: 'from_country_id') String fromCountryId,
    @JsonKey(name: 'from_country_name') String fromCountryName,
    @JsonKey(name: 'from_currency') String fromCurrency,
    @JsonKey(name: 'from_currency_symbol') String fromCurrencySymbol,
    @JsonKey(name: 'to_country_id') String toCountryId,
    @JsonKey(name: 'to_country_name') String toCountryName,
    @JsonKey(name: 'to_currency') String toCurrency,
    @JsonKey(name: 'to_currency_symbol') String toCurrencySymbol,
    @JsonKey(name: 'sender_amount') double senderAmount,
    @JsonKey(name: 'receiver_amount') double receiverAmount,
    @JsonKey(name: 'exchange_rate') double exchangeRate,
    @JsonKey(name: 'fee_value') double feeValue,
    @JsonKey(name: 'fee_included') bool feeIncluded,
    @JsonKey(name: 'total_to_pay') double totalToPay,
    @JsonKey(name: 'recipient_name') String recipientName,
    @JsonKey(name: 'recipient_phone') String recipientPhone,
    @JsonKey(name: 'payment_method') String paymentMethod,
    @JsonKey(name: 'receiving_method') String receivingMethod,
    @JsonKey(name: 'payment_instructions')
    PaymentInstructions paymentInstructions,
    Map<String, dynamic> breakdown,
  });

  $PaymentInstructionsCopyWith<$Res> get paymentInstructions;
}

/// @nodoc
class _$TransferPreviewResponseCopyWithImpl<
  $Res,
  $Val extends TransferPreviewResponse
>
    implements $TransferPreviewResponseCopyWith<$Res> {
  _$TransferPreviewResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransferPreviewResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fromCountryId = null,
    Object? fromCountryName = null,
    Object? fromCurrency = null,
    Object? fromCurrencySymbol = null,
    Object? toCountryId = null,
    Object? toCountryName = null,
    Object? toCurrency = null,
    Object? toCurrencySymbol = null,
    Object? senderAmount = null,
    Object? receiverAmount = null,
    Object? exchangeRate = null,
    Object? feeValue = null,
    Object? feeIncluded = null,
    Object? totalToPay = null,
    Object? recipientName = null,
    Object? recipientPhone = null,
    Object? paymentMethod = null,
    Object? receivingMethod = null,
    Object? paymentInstructions = null,
    Object? breakdown = null,
  }) {
    return _then(
      _value.copyWith(
            fromCountryId: null == fromCountryId
                ? _value.fromCountryId
                : fromCountryId // ignore: cast_nullable_to_non_nullable
                      as String,
            fromCountryName: null == fromCountryName
                ? _value.fromCountryName
                : fromCountryName // ignore: cast_nullable_to_non_nullable
                      as String,
            fromCurrency: null == fromCurrency
                ? _value.fromCurrency
                : fromCurrency // ignore: cast_nullable_to_non_nullable
                      as String,
            fromCurrencySymbol: null == fromCurrencySymbol
                ? _value.fromCurrencySymbol
                : fromCurrencySymbol // ignore: cast_nullable_to_non_nullable
                      as String,
            toCountryId: null == toCountryId
                ? _value.toCountryId
                : toCountryId // ignore: cast_nullable_to_non_nullable
                      as String,
            toCountryName: null == toCountryName
                ? _value.toCountryName
                : toCountryName // ignore: cast_nullable_to_non_nullable
                      as String,
            toCurrency: null == toCurrency
                ? _value.toCurrency
                : toCurrency // ignore: cast_nullable_to_non_nullable
                      as String,
            toCurrencySymbol: null == toCurrencySymbol
                ? _value.toCurrencySymbol
                : toCurrencySymbol // ignore: cast_nullable_to_non_nullable
                      as String,
            senderAmount: null == senderAmount
                ? _value.senderAmount
                : senderAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            receiverAmount: null == receiverAmount
                ? _value.receiverAmount
                : receiverAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            exchangeRate: null == exchangeRate
                ? _value.exchangeRate
                : exchangeRate // ignore: cast_nullable_to_non_nullable
                      as double,
            feeValue: null == feeValue
                ? _value.feeValue
                : feeValue // ignore: cast_nullable_to_non_nullable
                      as double,
            feeIncluded: null == feeIncluded
                ? _value.feeIncluded
                : feeIncluded // ignore: cast_nullable_to_non_nullable
                      as bool,
            totalToPay: null == totalToPay
                ? _value.totalToPay
                : totalToPay // ignore: cast_nullable_to_non_nullable
                      as double,
            recipientName: null == recipientName
                ? _value.recipientName
                : recipientName // ignore: cast_nullable_to_non_nullable
                      as String,
            recipientPhone: null == recipientPhone
                ? _value.recipientPhone
                : recipientPhone // ignore: cast_nullable_to_non_nullable
                      as String,
            paymentMethod: null == paymentMethod
                ? _value.paymentMethod
                : paymentMethod // ignore: cast_nullable_to_non_nullable
                      as String,
            receivingMethod: null == receivingMethod
                ? _value.receivingMethod
                : receivingMethod // ignore: cast_nullable_to_non_nullable
                      as String,
            paymentInstructions: null == paymentInstructions
                ? _value.paymentInstructions
                : paymentInstructions // ignore: cast_nullable_to_non_nullable
                      as PaymentInstructions,
            breakdown: null == breakdown
                ? _value.breakdown
                : breakdown // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
          )
          as $Val,
    );
  }

  /// Create a copy of TransferPreviewResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PaymentInstructionsCopyWith<$Res> get paymentInstructions {
    return $PaymentInstructionsCopyWith<$Res>(_value.paymentInstructions, (
      value,
    ) {
      return _then(_value.copyWith(paymentInstructions: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TransferPreviewResponseImplCopyWith<$Res>
    implements $TransferPreviewResponseCopyWith<$Res> {
  factory _$$TransferPreviewResponseImplCopyWith(
    _$TransferPreviewResponseImpl value,
    $Res Function(_$TransferPreviewResponseImpl) then,
  ) = __$$TransferPreviewResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'from_country_id') String fromCountryId,
    @JsonKey(name: 'from_country_name') String fromCountryName,
    @JsonKey(name: 'from_currency') String fromCurrency,
    @JsonKey(name: 'from_currency_symbol') String fromCurrencySymbol,
    @JsonKey(name: 'to_country_id') String toCountryId,
    @JsonKey(name: 'to_country_name') String toCountryName,
    @JsonKey(name: 'to_currency') String toCurrency,
    @JsonKey(name: 'to_currency_symbol') String toCurrencySymbol,
    @JsonKey(name: 'sender_amount') double senderAmount,
    @JsonKey(name: 'receiver_amount') double receiverAmount,
    @JsonKey(name: 'exchange_rate') double exchangeRate,
    @JsonKey(name: 'fee_value') double feeValue,
    @JsonKey(name: 'fee_included') bool feeIncluded,
    @JsonKey(name: 'total_to_pay') double totalToPay,
    @JsonKey(name: 'recipient_name') String recipientName,
    @JsonKey(name: 'recipient_phone') String recipientPhone,
    @JsonKey(name: 'payment_method') String paymentMethod,
    @JsonKey(name: 'receiving_method') String receivingMethod,
    @JsonKey(name: 'payment_instructions')
    PaymentInstructions paymentInstructions,
    Map<String, dynamic> breakdown,
  });

  @override
  $PaymentInstructionsCopyWith<$Res> get paymentInstructions;
}

/// @nodoc
class __$$TransferPreviewResponseImplCopyWithImpl<$Res>
    extends
        _$TransferPreviewResponseCopyWithImpl<
          $Res,
          _$TransferPreviewResponseImpl
        >
    implements _$$TransferPreviewResponseImplCopyWith<$Res> {
  __$$TransferPreviewResponseImplCopyWithImpl(
    _$TransferPreviewResponseImpl _value,
    $Res Function(_$TransferPreviewResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferPreviewResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fromCountryId = null,
    Object? fromCountryName = null,
    Object? fromCurrency = null,
    Object? fromCurrencySymbol = null,
    Object? toCountryId = null,
    Object? toCountryName = null,
    Object? toCurrency = null,
    Object? toCurrencySymbol = null,
    Object? senderAmount = null,
    Object? receiverAmount = null,
    Object? exchangeRate = null,
    Object? feeValue = null,
    Object? feeIncluded = null,
    Object? totalToPay = null,
    Object? recipientName = null,
    Object? recipientPhone = null,
    Object? paymentMethod = null,
    Object? receivingMethod = null,
    Object? paymentInstructions = null,
    Object? breakdown = null,
  }) {
    return _then(
      _$TransferPreviewResponseImpl(
        fromCountryId: null == fromCountryId
            ? _value.fromCountryId
            : fromCountryId // ignore: cast_nullable_to_non_nullable
                  as String,
        fromCountryName: null == fromCountryName
            ? _value.fromCountryName
            : fromCountryName // ignore: cast_nullable_to_non_nullable
                  as String,
        fromCurrency: null == fromCurrency
            ? _value.fromCurrency
            : fromCurrency // ignore: cast_nullable_to_non_nullable
                  as String,
        fromCurrencySymbol: null == fromCurrencySymbol
            ? _value.fromCurrencySymbol
            : fromCurrencySymbol // ignore: cast_nullable_to_non_nullable
                  as String,
        toCountryId: null == toCountryId
            ? _value.toCountryId
            : toCountryId // ignore: cast_nullable_to_non_nullable
                  as String,
        toCountryName: null == toCountryName
            ? _value.toCountryName
            : toCountryName // ignore: cast_nullable_to_non_nullable
                  as String,
        toCurrency: null == toCurrency
            ? _value.toCurrency
            : toCurrency // ignore: cast_nullable_to_non_nullable
                  as String,
        toCurrencySymbol: null == toCurrencySymbol
            ? _value.toCurrencySymbol
            : toCurrencySymbol // ignore: cast_nullable_to_non_nullable
                  as String,
        senderAmount: null == senderAmount
            ? _value.senderAmount
            : senderAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        receiverAmount: null == receiverAmount
            ? _value.receiverAmount
            : receiverAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        exchangeRate: null == exchangeRate
            ? _value.exchangeRate
            : exchangeRate // ignore: cast_nullable_to_non_nullable
                  as double,
        feeValue: null == feeValue
            ? _value.feeValue
            : feeValue // ignore: cast_nullable_to_non_nullable
                  as double,
        feeIncluded: null == feeIncluded
            ? _value.feeIncluded
            : feeIncluded // ignore: cast_nullable_to_non_nullable
                  as bool,
        totalToPay: null == totalToPay
            ? _value.totalToPay
            : totalToPay // ignore: cast_nullable_to_non_nullable
                  as double,
        recipientName: null == recipientName
            ? _value.recipientName
            : recipientName // ignore: cast_nullable_to_non_nullable
                  as String,
        recipientPhone: null == recipientPhone
            ? _value.recipientPhone
            : recipientPhone // ignore: cast_nullable_to_non_nullable
                  as String,
        paymentMethod: null == paymentMethod
            ? _value.paymentMethod
            : paymentMethod // ignore: cast_nullable_to_non_nullable
                  as String,
        receivingMethod: null == receivingMethod
            ? _value.receivingMethod
            : receivingMethod // ignore: cast_nullable_to_non_nullable
                  as String,
        paymentInstructions: null == paymentInstructions
            ? _value.paymentInstructions
            : paymentInstructions // ignore: cast_nullable_to_non_nullable
                  as PaymentInstructions,
        breakdown: null == breakdown
            ? _value._breakdown
            : breakdown // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TransferPreviewResponseImpl extends _TransferPreviewResponse {
  const _$TransferPreviewResponseImpl({
    @JsonKey(name: 'from_country_id') required this.fromCountryId,
    @JsonKey(name: 'from_country_name') required this.fromCountryName,
    @JsonKey(name: 'from_currency') required this.fromCurrency,
    @JsonKey(name: 'from_currency_symbol') required this.fromCurrencySymbol,
    @JsonKey(name: 'to_country_id') required this.toCountryId,
    @JsonKey(name: 'to_country_name') required this.toCountryName,
    @JsonKey(name: 'to_currency') required this.toCurrency,
    @JsonKey(name: 'to_currency_symbol') required this.toCurrencySymbol,
    @JsonKey(name: 'sender_amount') required this.senderAmount,
    @JsonKey(name: 'receiver_amount') required this.receiverAmount,
    @JsonKey(name: 'exchange_rate') required this.exchangeRate,
    @JsonKey(name: 'fee_value') required this.feeValue,
    @JsonKey(name: 'fee_included') required this.feeIncluded,
    @JsonKey(name: 'total_to_pay') required this.totalToPay,
    @JsonKey(name: 'recipient_name') required this.recipientName,
    @JsonKey(name: 'recipient_phone') required this.recipientPhone,
    @JsonKey(name: 'payment_method') required this.paymentMethod,
    @JsonKey(name: 'receiving_method') required this.receivingMethod,
    @JsonKey(name: 'payment_instructions') required this.paymentInstructions,
    required final Map<String, dynamic> breakdown,
  }) : _breakdown = breakdown,
       super._();

  factory _$TransferPreviewResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransferPreviewResponseImplFromJson(json);

  // Informations pays et devises - Source
  @override
  @JsonKey(name: 'from_country_id')
  final String fromCountryId;
  @override
  @JsonKey(name: 'from_country_name')
  final String fromCountryName;
  @override
  @JsonKey(name: 'from_currency')
  final String fromCurrency;
  @override
  @JsonKey(name: 'from_currency_symbol')
  final String fromCurrencySymbol;
  // Informations pays et devises - Destination
  @override
  @JsonKey(name: 'to_country_id')
  final String toCountryId;
  @override
  @JsonKey(name: 'to_country_name')
  final String toCountryName;
  @override
  @JsonKey(name: 'to_currency')
  final String toCurrency;
  @override
  @JsonKey(name: 'to_currency_symbol')
  final String toCurrencySymbol;
  // Montants calculés
  @override
  @JsonKey(name: 'sender_amount')
  final double senderAmount;
  @override
  @JsonKey(name: 'receiver_amount')
  final double receiverAmount;
  @override
  @JsonKey(name: 'exchange_rate')
  final double exchangeRate;
  @override
  @JsonKey(name: 'fee_value')
  final double feeValue;
  @override
  @JsonKey(name: 'fee_included')
  final bool feeIncluded;
  @override
  @JsonKey(name: 'total_to_pay')
  final double totalToPay;
  // Informations destinataire
  @override
  @JsonKey(name: 'recipient_name')
  final String recipientName;
  @override
  @JsonKey(name: 'recipient_phone')
  final String recipientPhone;
  // Méthodes choisies
  @override
  @JsonKey(name: 'payment_method')
  final String paymentMethod;
  @override
  @JsonKey(name: 'receiving_method')
  final String receivingMethod;
  @override
  @JsonKey(name: 'payment_instructions')
  final PaymentInstructions paymentInstructions;
  // Détail pour affichage
  final Map<String, dynamic> _breakdown;
  // Détail pour affichage
  @override
  Map<String, dynamic> get breakdown {
    if (_breakdown is EqualUnmodifiableMapView) return _breakdown;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_breakdown);
  }

  @override
  String toString() {
    return 'TransferPreviewResponse(fromCountryId: $fromCountryId, fromCountryName: $fromCountryName, fromCurrency: $fromCurrency, fromCurrencySymbol: $fromCurrencySymbol, toCountryId: $toCountryId, toCountryName: $toCountryName, toCurrency: $toCurrency, toCurrencySymbol: $toCurrencySymbol, senderAmount: $senderAmount, receiverAmount: $receiverAmount, exchangeRate: $exchangeRate, feeValue: $feeValue, feeIncluded: $feeIncluded, totalToPay: $totalToPay, recipientName: $recipientName, recipientPhone: $recipientPhone, paymentMethod: $paymentMethod, receivingMethod: $receivingMethod, paymentInstructions: $paymentInstructions, breakdown: $breakdown)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferPreviewResponseImpl &&
            (identical(other.fromCountryId, fromCountryId) ||
                other.fromCountryId == fromCountryId) &&
            (identical(other.fromCountryName, fromCountryName) ||
                other.fromCountryName == fromCountryName) &&
            (identical(other.fromCurrency, fromCurrency) ||
                other.fromCurrency == fromCurrency) &&
            (identical(other.fromCurrencySymbol, fromCurrencySymbol) ||
                other.fromCurrencySymbol == fromCurrencySymbol) &&
            (identical(other.toCountryId, toCountryId) ||
                other.toCountryId == toCountryId) &&
            (identical(other.toCountryName, toCountryName) ||
                other.toCountryName == toCountryName) &&
            (identical(other.toCurrency, toCurrency) ||
                other.toCurrency == toCurrency) &&
            (identical(other.toCurrencySymbol, toCurrencySymbol) ||
                other.toCurrencySymbol == toCurrencySymbol) &&
            (identical(other.senderAmount, senderAmount) ||
                other.senderAmount == senderAmount) &&
            (identical(other.receiverAmount, receiverAmount) ||
                other.receiverAmount == receiverAmount) &&
            (identical(other.exchangeRate, exchangeRate) ||
                other.exchangeRate == exchangeRate) &&
            (identical(other.feeValue, feeValue) ||
                other.feeValue == feeValue) &&
            (identical(other.feeIncluded, feeIncluded) ||
                other.feeIncluded == feeIncluded) &&
            (identical(other.totalToPay, totalToPay) ||
                other.totalToPay == totalToPay) &&
            (identical(other.recipientName, recipientName) ||
                other.recipientName == recipientName) &&
            (identical(other.recipientPhone, recipientPhone) ||
                other.recipientPhone == recipientPhone) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.receivingMethod, receivingMethod) ||
                other.receivingMethod == receivingMethod) &&
            (identical(other.paymentInstructions, paymentInstructions) ||
                other.paymentInstructions == paymentInstructions) &&
            const DeepCollectionEquality().equals(
              other._breakdown,
              _breakdown,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    fromCountryId,
    fromCountryName,
    fromCurrency,
    fromCurrencySymbol,
    toCountryId,
    toCountryName,
    toCurrency,
    toCurrencySymbol,
    senderAmount,
    receiverAmount,
    exchangeRate,
    feeValue,
    feeIncluded,
    totalToPay,
    recipientName,
    recipientPhone,
    paymentMethod,
    receivingMethod,
    paymentInstructions,
    const DeepCollectionEquality().hash(_breakdown),
  ]);

  /// Create a copy of TransferPreviewResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransferPreviewResponseImplCopyWith<_$TransferPreviewResponseImpl>
  get copyWith =>
      __$$TransferPreviewResponseImplCopyWithImpl<
        _$TransferPreviewResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransferPreviewResponseImplToJson(this);
  }
}

abstract class _TransferPreviewResponse extends TransferPreviewResponse {
  const factory _TransferPreviewResponse({
    @JsonKey(name: 'from_country_id') required final String fromCountryId,
    @JsonKey(name: 'from_country_name') required final String fromCountryName,
    @JsonKey(name: 'from_currency') required final String fromCurrency,
    @JsonKey(name: 'from_currency_symbol')
    required final String fromCurrencySymbol,
    @JsonKey(name: 'to_country_id') required final String toCountryId,
    @JsonKey(name: 'to_country_name') required final String toCountryName,
    @JsonKey(name: 'to_currency') required final String toCurrency,
    @JsonKey(name: 'to_currency_symbol') required final String toCurrencySymbol,
    @JsonKey(name: 'sender_amount') required final double senderAmount,
    @JsonKey(name: 'receiver_amount') required final double receiverAmount,
    @JsonKey(name: 'exchange_rate') required final double exchangeRate,
    @JsonKey(name: 'fee_value') required final double feeValue,
    @JsonKey(name: 'fee_included') required final bool feeIncluded,
    @JsonKey(name: 'total_to_pay') required final double totalToPay,
    @JsonKey(name: 'recipient_name') required final String recipientName,
    @JsonKey(name: 'recipient_phone') required final String recipientPhone,
    @JsonKey(name: 'payment_method') required final String paymentMethod,
    @JsonKey(name: 'receiving_method') required final String receivingMethod,
    @JsonKey(name: 'payment_instructions')
    required final PaymentInstructions paymentInstructions,
    required final Map<String, dynamic> breakdown,
  }) = _$TransferPreviewResponseImpl;
  const _TransferPreviewResponse._() : super._();

  factory _TransferPreviewResponse.fromJson(Map<String, dynamic> json) =
      _$TransferPreviewResponseImpl.fromJson;

  // Informations pays et devises - Source
  @override
  @JsonKey(name: 'from_country_id')
  String get fromCountryId;
  @override
  @JsonKey(name: 'from_country_name')
  String get fromCountryName;
  @override
  @JsonKey(name: 'from_currency')
  String get fromCurrency;
  @override
  @JsonKey(name: 'from_currency_symbol')
  String get fromCurrencySymbol; // Informations pays et devises - Destination
  @override
  @JsonKey(name: 'to_country_id')
  String get toCountryId;
  @override
  @JsonKey(name: 'to_country_name')
  String get toCountryName;
  @override
  @JsonKey(name: 'to_currency')
  String get toCurrency;
  @override
  @JsonKey(name: 'to_currency_symbol')
  String get toCurrencySymbol; // Montants calculés
  @override
  @JsonKey(name: 'sender_amount')
  double get senderAmount;
  @override
  @JsonKey(name: 'receiver_amount')
  double get receiverAmount;
  @override
  @JsonKey(name: 'exchange_rate')
  double get exchangeRate;
  @override
  @JsonKey(name: 'fee_value')
  double get feeValue;
  @override
  @JsonKey(name: 'fee_included')
  bool get feeIncluded;
  @override
  @JsonKey(name: 'total_to_pay')
  double get totalToPay; // Informations destinataire
  @override
  @JsonKey(name: 'recipient_name')
  String get recipientName;
  @override
  @JsonKey(name: 'recipient_phone')
  String get recipientPhone; // Méthodes choisies
  @override
  @JsonKey(name: 'payment_method')
  String get paymentMethod;
  @override
  @JsonKey(name: 'receiving_method')
  String get receivingMethod;
  @override
  @JsonKey(name: 'payment_instructions')
  PaymentInstructions get paymentInstructions; // Détail pour affichage
  @override
  Map<String, dynamic> get breakdown;

  /// Create a copy of TransferPreviewResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransferPreviewResponseImplCopyWith<_$TransferPreviewResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

TransferBreakdown _$TransferBreakdownFromJson(Map<String, dynamic> json) {
  return _TransferBreakdown.fromJson(json);
}

/// @nodoc
mixin _$TransferBreakdown {
  @JsonKey(name: 'you_send')
  String get youSend => throw _privateConstructorUsedError;
  String get fee => throw _privateConstructorUsedError;
  @JsonKey(name: 'fee_included')
  bool get feeIncluded => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_to_pay')
  String get totalToPay => throw _privateConstructorUsedError;
  @JsonKey(name: 'exchange_rate')
  String get exchangeRate => throw _privateConstructorUsedError;
  @JsonKey(name: 'they_receive')
  String get theyReceive => throw _privateConstructorUsedError;

  /// Serializes this TransferBreakdown to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TransferBreakdown
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransferBreakdownCopyWith<TransferBreakdown> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransferBreakdownCopyWith<$Res> {
  factory $TransferBreakdownCopyWith(
    TransferBreakdown value,
    $Res Function(TransferBreakdown) then,
  ) = _$TransferBreakdownCopyWithImpl<$Res, TransferBreakdown>;
  @useResult
  $Res call({
    @JsonKey(name: 'you_send') String youSend,
    String fee,
    @JsonKey(name: 'fee_included') bool feeIncluded,
    @JsonKey(name: 'total_to_pay') String totalToPay,
    @JsonKey(name: 'exchange_rate') String exchangeRate,
    @JsonKey(name: 'they_receive') String theyReceive,
  });
}

/// @nodoc
class _$TransferBreakdownCopyWithImpl<$Res, $Val extends TransferBreakdown>
    implements $TransferBreakdownCopyWith<$Res> {
  _$TransferBreakdownCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransferBreakdown
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? youSend = null,
    Object? fee = null,
    Object? feeIncluded = null,
    Object? totalToPay = null,
    Object? exchangeRate = null,
    Object? theyReceive = null,
  }) {
    return _then(
      _value.copyWith(
            youSend: null == youSend
                ? _value.youSend
                : youSend // ignore: cast_nullable_to_non_nullable
                      as String,
            fee: null == fee
                ? _value.fee
                : fee // ignore: cast_nullable_to_non_nullable
                      as String,
            feeIncluded: null == feeIncluded
                ? _value.feeIncluded
                : feeIncluded // ignore: cast_nullable_to_non_nullable
                      as bool,
            totalToPay: null == totalToPay
                ? _value.totalToPay
                : totalToPay // ignore: cast_nullable_to_non_nullable
                      as String,
            exchangeRate: null == exchangeRate
                ? _value.exchangeRate
                : exchangeRate // ignore: cast_nullable_to_non_nullable
                      as String,
            theyReceive: null == theyReceive
                ? _value.theyReceive
                : theyReceive // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TransferBreakdownImplCopyWith<$Res>
    implements $TransferBreakdownCopyWith<$Res> {
  factory _$$TransferBreakdownImplCopyWith(
    _$TransferBreakdownImpl value,
    $Res Function(_$TransferBreakdownImpl) then,
  ) = __$$TransferBreakdownImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'you_send') String youSend,
    String fee,
    @JsonKey(name: 'fee_included') bool feeIncluded,
    @JsonKey(name: 'total_to_pay') String totalToPay,
    @JsonKey(name: 'exchange_rate') String exchangeRate,
    @JsonKey(name: 'they_receive') String theyReceive,
  });
}

/// @nodoc
class __$$TransferBreakdownImplCopyWithImpl<$Res>
    extends _$TransferBreakdownCopyWithImpl<$Res, _$TransferBreakdownImpl>
    implements _$$TransferBreakdownImplCopyWith<$Res> {
  __$$TransferBreakdownImplCopyWithImpl(
    _$TransferBreakdownImpl _value,
    $Res Function(_$TransferBreakdownImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferBreakdown
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? youSend = null,
    Object? fee = null,
    Object? feeIncluded = null,
    Object? totalToPay = null,
    Object? exchangeRate = null,
    Object? theyReceive = null,
  }) {
    return _then(
      _$TransferBreakdownImpl(
        youSend: null == youSend
            ? _value.youSend
            : youSend // ignore: cast_nullable_to_non_nullable
                  as String,
        fee: null == fee
            ? _value.fee
            : fee // ignore: cast_nullable_to_non_nullable
                  as String,
        feeIncluded: null == feeIncluded
            ? _value.feeIncluded
            : feeIncluded // ignore: cast_nullable_to_non_nullable
                  as bool,
        totalToPay: null == totalToPay
            ? _value.totalToPay
            : totalToPay // ignore: cast_nullable_to_non_nullable
                  as String,
        exchangeRate: null == exchangeRate
            ? _value.exchangeRate
            : exchangeRate // ignore: cast_nullable_to_non_nullable
                  as String,
        theyReceive: null == theyReceive
            ? _value.theyReceive
            : theyReceive // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TransferBreakdownImpl implements _TransferBreakdown {
  const _$TransferBreakdownImpl({
    @JsonKey(name: 'you_send') required this.youSend,
    required this.fee,
    @JsonKey(name: 'fee_included') required this.feeIncluded,
    @JsonKey(name: 'total_to_pay') required this.totalToPay,
    @JsonKey(name: 'exchange_rate') required this.exchangeRate,
    @JsonKey(name: 'they_receive') required this.theyReceive,
  });

  factory _$TransferBreakdownImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransferBreakdownImplFromJson(json);

  @override
  @JsonKey(name: 'you_send')
  final String youSend;
  @override
  final String fee;
  @override
  @JsonKey(name: 'fee_included')
  final bool feeIncluded;
  @override
  @JsonKey(name: 'total_to_pay')
  final String totalToPay;
  @override
  @JsonKey(name: 'exchange_rate')
  final String exchangeRate;
  @override
  @JsonKey(name: 'they_receive')
  final String theyReceive;

  @override
  String toString() {
    return 'TransferBreakdown(youSend: $youSend, fee: $fee, feeIncluded: $feeIncluded, totalToPay: $totalToPay, exchangeRate: $exchangeRate, theyReceive: $theyReceive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferBreakdownImpl &&
            (identical(other.youSend, youSend) || other.youSend == youSend) &&
            (identical(other.fee, fee) || other.fee == fee) &&
            (identical(other.feeIncluded, feeIncluded) ||
                other.feeIncluded == feeIncluded) &&
            (identical(other.totalToPay, totalToPay) ||
                other.totalToPay == totalToPay) &&
            (identical(other.exchangeRate, exchangeRate) ||
                other.exchangeRate == exchangeRate) &&
            (identical(other.theyReceive, theyReceive) ||
                other.theyReceive == theyReceive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    youSend,
    fee,
    feeIncluded,
    totalToPay,
    exchangeRate,
    theyReceive,
  );

  /// Create a copy of TransferBreakdown
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransferBreakdownImplCopyWith<_$TransferBreakdownImpl> get copyWith =>
      __$$TransferBreakdownImplCopyWithImpl<_$TransferBreakdownImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TransferBreakdownImplToJson(this);
  }
}

abstract class _TransferBreakdown implements TransferBreakdown {
  const factory _TransferBreakdown({
    @JsonKey(name: 'you_send') required final String youSend,
    required final String fee,
    @JsonKey(name: 'fee_included') required final bool feeIncluded,
    @JsonKey(name: 'total_to_pay') required final String totalToPay,
    @JsonKey(name: 'exchange_rate') required final String exchangeRate,
    @JsonKey(name: 'they_receive') required final String theyReceive,
  }) = _$TransferBreakdownImpl;

  factory _TransferBreakdown.fromJson(Map<String, dynamic> json) =
      _$TransferBreakdownImpl.fromJson;

  @override
  @JsonKey(name: 'you_send')
  String get youSend;
  @override
  String get fee;
  @override
  @JsonKey(name: 'fee_included')
  bool get feeIncluded;
  @override
  @JsonKey(name: 'total_to_pay')
  String get totalToPay;
  @override
  @JsonKey(name: 'exchange_rate')
  String get exchangeRate;
  @override
  @JsonKey(name: 'they_receive')
  String get theyReceive;

  /// Create a copy of TransferBreakdown
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransferBreakdownImplCopyWith<_$TransferBreakdownImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PaymentInstructions _$PaymentInstructionsFromJson(Map<String, dynamic> json) {
  return _PaymentInstructions.fromJson(json);
}

/// @nodoc
mixin _$PaymentInstructions {
  @JsonKey(name: 'type')
  String get paymentType => throw _privateConstructorUsedError;
  @JsonKey(name: 'owner_name')
  String get ownerFullName => throw _privateConstructorUsedError;
  @JsonKey(name: 'account_number')
  String? get accountNumber => throw _privateConstructorUsedError;
  @JsonKey(name: 'phone_number')
  String? get phoneNumber => throw _privateConstructorUsedError;

  /// Serializes this PaymentInstructions to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PaymentInstructions
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaymentInstructionsCopyWith<PaymentInstructions> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentInstructionsCopyWith<$Res> {
  factory $PaymentInstructionsCopyWith(
    PaymentInstructions value,
    $Res Function(PaymentInstructions) then,
  ) = _$PaymentInstructionsCopyWithImpl<$Res, PaymentInstructions>;
  @useResult
  $Res call({
    @JsonKey(name: 'type') String paymentType,
    @JsonKey(name: 'owner_name') String ownerFullName,
    @JsonKey(name: 'account_number') String? accountNumber,
    @JsonKey(name: 'phone_number') String? phoneNumber,
  });
}

/// @nodoc
class _$PaymentInstructionsCopyWithImpl<$Res, $Val extends PaymentInstructions>
    implements $PaymentInstructionsCopyWith<$Res> {
  _$PaymentInstructionsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaymentInstructions
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? paymentType = null,
    Object? ownerFullName = null,
    Object? accountNumber = freezed,
    Object? phoneNumber = freezed,
  }) {
    return _then(
      _value.copyWith(
            paymentType: null == paymentType
                ? _value.paymentType
                : paymentType // ignore: cast_nullable_to_non_nullable
                      as String,
            ownerFullName: null == ownerFullName
                ? _value.ownerFullName
                : ownerFullName // ignore: cast_nullable_to_non_nullable
                      as String,
            accountNumber: freezed == accountNumber
                ? _value.accountNumber
                : accountNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            phoneNumber: freezed == phoneNumber
                ? _value.phoneNumber
                : phoneNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PaymentInstructionsImplCopyWith<$Res>
    implements $PaymentInstructionsCopyWith<$Res> {
  factory _$$PaymentInstructionsImplCopyWith(
    _$PaymentInstructionsImpl value,
    $Res Function(_$PaymentInstructionsImpl) then,
  ) = __$$PaymentInstructionsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'type') String paymentType,
    @JsonKey(name: 'owner_name') String ownerFullName,
    @JsonKey(name: 'account_number') String? accountNumber,
    @JsonKey(name: 'phone_number') String? phoneNumber,
  });
}

/// @nodoc
class __$$PaymentInstructionsImplCopyWithImpl<$Res>
    extends _$PaymentInstructionsCopyWithImpl<$Res, _$PaymentInstructionsImpl>
    implements _$$PaymentInstructionsImplCopyWith<$Res> {
  __$$PaymentInstructionsImplCopyWithImpl(
    _$PaymentInstructionsImpl _value,
    $Res Function(_$PaymentInstructionsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PaymentInstructions
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? paymentType = null,
    Object? ownerFullName = null,
    Object? accountNumber = freezed,
    Object? phoneNumber = freezed,
  }) {
    return _then(
      _$PaymentInstructionsImpl(
        paymentType: null == paymentType
            ? _value.paymentType
            : paymentType // ignore: cast_nullable_to_non_nullable
                  as String,
        ownerFullName: null == ownerFullName
            ? _value.ownerFullName
            : ownerFullName // ignore: cast_nullable_to_non_nullable
                  as String,
        accountNumber: freezed == accountNumber
            ? _value.accountNumber
            : accountNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        phoneNumber: freezed == phoneNumber
            ? _value.phoneNumber
            : phoneNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PaymentInstructionsImpl implements _PaymentInstructions {
  const _$PaymentInstructionsImpl({
    @JsonKey(name: 'type') required this.paymentType,
    @JsonKey(name: 'owner_name') required this.ownerFullName,
    @JsonKey(name: 'account_number') this.accountNumber,
    @JsonKey(name: 'phone_number') this.phoneNumber,
  });

  factory _$PaymentInstructionsImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentInstructionsImplFromJson(json);

  @override
  @JsonKey(name: 'type')
  final String paymentType;
  @override
  @JsonKey(name: 'owner_name')
  final String ownerFullName;
  @override
  @JsonKey(name: 'account_number')
  final String? accountNumber;
  @override
  @JsonKey(name: 'phone_number')
  final String? phoneNumber;

  @override
  String toString() {
    return 'PaymentInstructions(paymentType: $paymentType, ownerFullName: $ownerFullName, accountNumber: $accountNumber, phoneNumber: $phoneNumber)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentInstructionsImpl &&
            (identical(other.paymentType, paymentType) ||
                other.paymentType == paymentType) &&
            (identical(other.ownerFullName, ownerFullName) ||
                other.ownerFullName == ownerFullName) &&
            (identical(other.accountNumber, accountNumber) ||
                other.accountNumber == accountNumber) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    paymentType,
    ownerFullName,
    accountNumber,
    phoneNumber,
  );

  /// Create a copy of PaymentInstructions
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentInstructionsImplCopyWith<_$PaymentInstructionsImpl> get copyWith =>
      __$$PaymentInstructionsImplCopyWithImpl<_$PaymentInstructionsImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentInstructionsImplToJson(this);
  }
}

abstract class _PaymentInstructions implements PaymentInstructions {
  const factory _PaymentInstructions({
    @JsonKey(name: 'type') required final String paymentType,
    @JsonKey(name: 'owner_name') required final String ownerFullName,
    @JsonKey(name: 'account_number') final String? accountNumber,
    @JsonKey(name: 'phone_number') final String? phoneNumber,
  }) = _$PaymentInstructionsImpl;

  factory _PaymentInstructions.fromJson(Map<String, dynamic> json) =
      _$PaymentInstructionsImpl.fromJson;

  @override
  @JsonKey(name: 'type')
  String get paymentType;
  @override
  @JsonKey(name: 'owner_name')
  String get ownerFullName;
  @override
  @JsonKey(name: 'account_number')
  String? get accountNumber;
  @override
  @JsonKey(name: 'phone_number')
  String? get phoneNumber;

  /// Create a copy of PaymentInstructions
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaymentInstructionsImplCopyWith<_$PaymentInstructionsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
