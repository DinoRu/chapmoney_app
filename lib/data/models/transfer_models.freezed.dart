// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transfer_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TransferQuote _$TransferQuoteFromJson(Map<String, dynamic> json) {
  return _TransferQuote.fromJson(json);
}

/// @nodoc
mixin _$TransferQuote {
  String get fromCountryId => throw _privateConstructorUsedError;
  String get fromCountryName => throw _privateConstructorUsedError;
  String get fromCurrency => throw _privateConstructorUsedError;
  String get fromCurrencySymbol => throw _privateConstructorUsedError;
  String get toCountryId => throw _privateConstructorUsedError;
  String get toCountryName => throw _privateConstructorUsedError;
  String get toCurrency => throw _privateConstructorUsedError;
  String get toCurrencySymbol => throw _privateConstructorUsedError;
  double get senderAmount => throw _privateConstructorUsedError;
  double get receiverAmount => throw _privateConstructorUsedError;
  double get exchangeRate => throw _privateConstructorUsedError;
  double get inverseRate => throw _privateConstructorUsedError;
  double get feeAmount => throw _privateConstructorUsedError;
  bool get feeIncluded => throw _privateConstructorUsedError;
  double get totalToPay => throw _privateConstructorUsedError;
  Map<String, dynamic> get breakdown => throw _privateConstructorUsedError;
  String? get rateExpiresAt => throw _privateConstructorUsedError;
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
    String fromCountryId,
    String fromCountryName,
    String fromCurrency,
    String fromCurrencySymbol,
    String toCountryId,
    String toCountryName,
    String toCurrency,
    String toCurrencySymbol,
    double senderAmount,
    double receiverAmount,
    double exchangeRate,
    double inverseRate,
    double feeAmount,
    bool feeIncluded,
    double totalToPay,
    Map<String, dynamic> breakdown,
    String? rateExpiresAt,
    String? estimatedDelivery,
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
    Object? inverseRate = null,
    Object? feeAmount = null,
    Object? feeIncluded = null,
    Object? totalToPay = null,
    Object? breakdown = null,
    Object? rateExpiresAt = freezed,
    Object? estimatedDelivery = freezed,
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
            inverseRate: null == inverseRate
                ? _value.inverseRate
                : inverseRate // ignore: cast_nullable_to_non_nullable
                      as double,
            feeAmount: null == feeAmount
                ? _value.feeAmount
                : feeAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            feeIncluded: null == feeIncluded
                ? _value.feeIncluded
                : feeIncluded // ignore: cast_nullable_to_non_nullable
                      as bool,
            totalToPay: null == totalToPay
                ? _value.totalToPay
                : totalToPay // ignore: cast_nullable_to_non_nullable
                      as double,
            breakdown: null == breakdown
                ? _value.breakdown
                : breakdown // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
            rateExpiresAt: freezed == rateExpiresAt
                ? _value.rateExpiresAt
                : rateExpiresAt // ignore: cast_nullable_to_non_nullable
                      as String?,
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
    String fromCountryId,
    String fromCountryName,
    String fromCurrency,
    String fromCurrencySymbol,
    String toCountryId,
    String toCountryName,
    String toCurrency,
    String toCurrencySymbol,
    double senderAmount,
    double receiverAmount,
    double exchangeRate,
    double inverseRate,
    double feeAmount,
    bool feeIncluded,
    double totalToPay,
    Map<String, dynamic> breakdown,
    String? rateExpiresAt,
    String? estimatedDelivery,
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
    Object? inverseRate = null,
    Object? feeAmount = null,
    Object? feeIncluded = null,
    Object? totalToPay = null,
    Object? breakdown = null,
    Object? rateExpiresAt = freezed,
    Object? estimatedDelivery = freezed,
  }) {
    return _then(
      _$TransferQuoteImpl(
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
        inverseRate: null == inverseRate
            ? _value.inverseRate
            : inverseRate // ignore: cast_nullable_to_non_nullable
                  as double,
        feeAmount: null == feeAmount
            ? _value.feeAmount
            : feeAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        feeIncluded: null == feeIncluded
            ? _value.feeIncluded
            : feeIncluded // ignore: cast_nullable_to_non_nullable
                  as bool,
        totalToPay: null == totalToPay
            ? _value.totalToPay
            : totalToPay // ignore: cast_nullable_to_non_nullable
                  as double,
        breakdown: null == breakdown
            ? _value._breakdown
            : breakdown // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
        rateExpiresAt: freezed == rateExpiresAt
            ? _value.rateExpiresAt
            : rateExpiresAt // ignore: cast_nullable_to_non_nullable
                  as String?,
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
    required this.fromCountryId,
    required this.fromCountryName,
    required this.fromCurrency,
    required this.fromCurrencySymbol,
    required this.toCountryId,
    required this.toCountryName,
    required this.toCurrency,
    required this.toCurrencySymbol,
    required this.senderAmount,
    required this.receiverAmount,
    required this.exchangeRate,
    required this.inverseRate,
    required this.feeAmount,
    required this.feeIncluded,
    required this.totalToPay,
    required final Map<String, dynamic> breakdown,
    this.rateExpiresAt,
    this.estimatedDelivery,
  }) : _breakdown = breakdown;

  factory _$TransferQuoteImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransferQuoteImplFromJson(json);

  @override
  final String fromCountryId;
  @override
  final String fromCountryName;
  @override
  final String fromCurrency;
  @override
  final String fromCurrencySymbol;
  @override
  final String toCountryId;
  @override
  final String toCountryName;
  @override
  final String toCurrency;
  @override
  final String toCurrencySymbol;
  @override
  final double senderAmount;
  @override
  final double receiverAmount;
  @override
  final double exchangeRate;
  @override
  final double inverseRate;
  @override
  final double feeAmount;
  @override
  final bool feeIncluded;
  @override
  final double totalToPay;
  final Map<String, dynamic> _breakdown;
  @override
  Map<String, dynamic> get breakdown {
    if (_breakdown is EqualUnmodifiableMapView) return _breakdown;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_breakdown);
  }

  @override
  final String? rateExpiresAt;
  @override
  final String? estimatedDelivery;

  @override
  String toString() {
    return 'TransferQuote(fromCountryId: $fromCountryId, fromCountryName: $fromCountryName, fromCurrency: $fromCurrency, fromCurrencySymbol: $fromCurrencySymbol, toCountryId: $toCountryId, toCountryName: $toCountryName, toCurrency: $toCurrency, toCurrencySymbol: $toCurrencySymbol, senderAmount: $senderAmount, receiverAmount: $receiverAmount, exchangeRate: $exchangeRate, inverseRate: $inverseRate, feeAmount: $feeAmount, feeIncluded: $feeIncluded, totalToPay: $totalToPay, breakdown: $breakdown, rateExpiresAt: $rateExpiresAt, estimatedDelivery: $estimatedDelivery)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferQuoteImpl &&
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
            (identical(other.inverseRate, inverseRate) ||
                other.inverseRate == inverseRate) &&
            (identical(other.feeAmount, feeAmount) ||
                other.feeAmount == feeAmount) &&
            (identical(other.feeIncluded, feeIncluded) ||
                other.feeIncluded == feeIncluded) &&
            (identical(other.totalToPay, totalToPay) ||
                other.totalToPay == totalToPay) &&
            const DeepCollectionEquality().equals(
              other._breakdown,
              _breakdown,
            ) &&
            (identical(other.rateExpiresAt, rateExpiresAt) ||
                other.rateExpiresAt == rateExpiresAt) &&
            (identical(other.estimatedDelivery, estimatedDelivery) ||
                other.estimatedDelivery == estimatedDelivery));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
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
    inverseRate,
    feeAmount,
    feeIncluded,
    totalToPay,
    const DeepCollectionEquality().hash(_breakdown),
    rateExpiresAt,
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
    required final String fromCountryId,
    required final String fromCountryName,
    required final String fromCurrency,
    required final String fromCurrencySymbol,
    required final String toCountryId,
    required final String toCountryName,
    required final String toCurrency,
    required final String toCurrencySymbol,
    required final double senderAmount,
    required final double receiverAmount,
    required final double exchangeRate,
    required final double inverseRate,
    required final double feeAmount,
    required final bool feeIncluded,
    required final double totalToPay,
    required final Map<String, dynamic> breakdown,
    final String? rateExpiresAt,
    final String? estimatedDelivery,
  }) = _$TransferQuoteImpl;

  factory _TransferQuote.fromJson(Map<String, dynamic> json) =
      _$TransferQuoteImpl.fromJson;

  @override
  String get fromCountryId;
  @override
  String get fromCountryName;
  @override
  String get fromCurrency;
  @override
  String get fromCurrencySymbol;
  @override
  String get toCountryId;
  @override
  String get toCountryName;
  @override
  String get toCurrency;
  @override
  String get toCurrencySymbol;
  @override
  double get senderAmount;
  @override
  double get receiverAmount;
  @override
  double get exchangeRate;
  @override
  double get inverseRate;
  @override
  double get feeAmount;
  @override
  bool get feeIncluded;
  @override
  double get totalToPay;
  @override
  Map<String, dynamic> get breakdown;
  @override
  String? get rateExpiresAt;
  @override
  String? get estimatedDelivery;

  /// Create a copy of TransferQuote
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransferQuoteImplCopyWith<_$TransferQuoteImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TransferMethodsResponse _$TransferMethodsResponseFromJson(
  Map<String, dynamic> json,
) {
  return _TransferMethodsResponse.fromJson(json);
}

/// @nodoc
mixin _$TransferMethodsResponse {
  CountryWithMethods get fromCountry => throw _privateConstructorUsedError;
  CountryWithMethods get toCountry => throw _privateConstructorUsedError;
  List<PaymentType> get paymentMethods => throw _privateConstructorUsedError;
  List<ReceivingType> get receivingMethods =>
      throw _privateConstructorUsedError;
  bool get canTransfer => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;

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
    CountryWithMethods fromCountry,
    CountryWithMethods toCountry,
    List<PaymentType> paymentMethods,
    List<ReceivingType> receivingMethods,
    bool canTransfer,
    String? message,
  });

  $CountryWithMethodsCopyWith<$Res> get fromCountry;
  $CountryWithMethodsCopyWith<$Res> get toCountry;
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
  $Res call({
    Object? fromCountry = null,
    Object? toCountry = null,
    Object? paymentMethods = null,
    Object? receivingMethods = null,
    Object? canTransfer = null,
    Object? message = freezed,
  }) {
    return _then(
      _value.copyWith(
            fromCountry: null == fromCountry
                ? _value.fromCountry
                : fromCountry // ignore: cast_nullable_to_non_nullable
                      as CountryWithMethods,
            toCountry: null == toCountry
                ? _value.toCountry
                : toCountry // ignore: cast_nullable_to_non_nullable
                      as CountryWithMethods,
            paymentMethods: null == paymentMethods
                ? _value.paymentMethods
                : paymentMethods // ignore: cast_nullable_to_non_nullable
                      as List<PaymentType>,
            receivingMethods: null == receivingMethods
                ? _value.receivingMethods
                : receivingMethods // ignore: cast_nullable_to_non_nullable
                      as List<ReceivingType>,
            canTransfer: null == canTransfer
                ? _value.canTransfer
                : canTransfer // ignore: cast_nullable_to_non_nullable
                      as bool,
            message: freezed == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of TransferMethodsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CountryWithMethodsCopyWith<$Res> get fromCountry {
    return $CountryWithMethodsCopyWith<$Res>(_value.fromCountry, (value) {
      return _then(_value.copyWith(fromCountry: value) as $Val);
    });
  }

  /// Create a copy of TransferMethodsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CountryWithMethodsCopyWith<$Res> get toCountry {
    return $CountryWithMethodsCopyWith<$Res>(_value.toCountry, (value) {
      return _then(_value.copyWith(toCountry: value) as $Val);
    });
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
    CountryWithMethods fromCountry,
    CountryWithMethods toCountry,
    List<PaymentType> paymentMethods,
    List<ReceivingType> receivingMethods,
    bool canTransfer,
    String? message,
  });

  @override
  $CountryWithMethodsCopyWith<$Res> get fromCountry;
  @override
  $CountryWithMethodsCopyWith<$Res> get toCountry;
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
  $Res call({
    Object? fromCountry = null,
    Object? toCountry = null,
    Object? paymentMethods = null,
    Object? receivingMethods = null,
    Object? canTransfer = null,
    Object? message = freezed,
  }) {
    return _then(
      _$TransferMethodsResponseImpl(
        fromCountry: null == fromCountry
            ? _value.fromCountry
            : fromCountry // ignore: cast_nullable_to_non_nullable
                  as CountryWithMethods,
        toCountry: null == toCountry
            ? _value.toCountry
            : toCountry // ignore: cast_nullable_to_non_nullable
                  as CountryWithMethods,
        paymentMethods: null == paymentMethods
            ? _value._paymentMethods
            : paymentMethods // ignore: cast_nullable_to_non_nullable
                  as List<PaymentType>,
        receivingMethods: null == receivingMethods
            ? _value._receivingMethods
            : receivingMethods // ignore: cast_nullable_to_non_nullable
                  as List<ReceivingType>,
        canTransfer: null == canTransfer
            ? _value.canTransfer
            : canTransfer // ignore: cast_nullable_to_non_nullable
                  as bool,
        message: freezed == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TransferMethodsResponseImpl implements _TransferMethodsResponse {
  const _$TransferMethodsResponseImpl({
    required this.fromCountry,
    required this.toCountry,
    required final List<PaymentType> paymentMethods,
    required final List<ReceivingType> receivingMethods,
    required this.canTransfer,
    this.message,
  }) : _paymentMethods = paymentMethods,
       _receivingMethods = receivingMethods;

  factory _$TransferMethodsResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransferMethodsResponseImplFromJson(json);

  @override
  final CountryWithMethods fromCountry;
  @override
  final CountryWithMethods toCountry;
  final List<PaymentType> _paymentMethods;
  @override
  List<PaymentType> get paymentMethods {
    if (_paymentMethods is EqualUnmodifiableListView) return _paymentMethods;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_paymentMethods);
  }

  final List<ReceivingType> _receivingMethods;
  @override
  List<ReceivingType> get receivingMethods {
    if (_receivingMethods is EqualUnmodifiableListView)
      return _receivingMethods;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_receivingMethods);
  }

  @override
  final bool canTransfer;
  @override
  final String? message;

  @override
  String toString() {
    return 'TransferMethodsResponse(fromCountry: $fromCountry, toCountry: $toCountry, paymentMethods: $paymentMethods, receivingMethods: $receivingMethods, canTransfer: $canTransfer, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferMethodsResponseImpl &&
            (identical(other.fromCountry, fromCountry) ||
                other.fromCountry == fromCountry) &&
            (identical(other.toCountry, toCountry) ||
                other.toCountry == toCountry) &&
            const DeepCollectionEquality().equals(
              other._paymentMethods,
              _paymentMethods,
            ) &&
            const DeepCollectionEquality().equals(
              other._receivingMethods,
              _receivingMethods,
            ) &&
            (identical(other.canTransfer, canTransfer) ||
                other.canTransfer == canTransfer) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    fromCountry,
    toCountry,
    const DeepCollectionEquality().hash(_paymentMethods),
    const DeepCollectionEquality().hash(_receivingMethods),
    canTransfer,
    message,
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
    required final CountryWithMethods fromCountry,
    required final CountryWithMethods toCountry,
    required final List<PaymentType> paymentMethods,
    required final List<ReceivingType> receivingMethods,
    required final bool canTransfer,
    final String? message,
  }) = _$TransferMethodsResponseImpl;

  factory _TransferMethodsResponse.fromJson(Map<String, dynamic> json) =
      _$TransferMethodsResponseImpl.fromJson;

  @override
  CountryWithMethods get fromCountry;
  @override
  CountryWithMethods get toCountry;
  @override
  List<PaymentType> get paymentMethods;
  @override
  List<ReceivingType> get receivingMethods;
  @override
  bool get canTransfer;
  @override
  String? get message;

  /// Create a copy of TransferMethodsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransferMethodsResponseImplCopyWith<_$TransferMethodsResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}
