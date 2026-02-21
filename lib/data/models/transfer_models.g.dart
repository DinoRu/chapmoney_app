// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transfer_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TransferQuoteImpl _$$TransferQuoteImplFromJson(Map<String, dynamic> json) =>
    _$TransferQuoteImpl(
      fromCountryId: json['fromCountryId'] as String,
      fromCountryName: json['fromCountryName'] as String,
      fromCurrency: json['fromCurrency'] as String,
      fromCurrencySymbol: json['fromCurrencySymbol'] as String,
      toCountryId: json['toCountryId'] as String,
      toCountryName: json['toCountryName'] as String,
      toCurrency: json['toCurrency'] as String,
      toCurrencySymbol: json['toCurrencySymbol'] as String,
      senderAmount: (json['senderAmount'] as num).toDouble(),
      receiverAmount: (json['receiverAmount'] as num).toDouble(),
      exchangeRate: (json['exchangeRate'] as num).toDouble(),
      inverseRate: (json['inverseRate'] as num).toDouble(),
      feeAmount: (json['feeAmount'] as num).toDouble(),
      feeIncluded: json['feeIncluded'] as bool,
      totalToPay: (json['totalToPay'] as num).toDouble(),
      breakdown: json['breakdown'] as Map<String, dynamic>,
      rateExpiresAt: json['rateExpiresAt'] as String?,
      estimatedDelivery: json['estimatedDelivery'] as String?,
    );

Map<String, dynamic> _$$TransferQuoteImplToJson(_$TransferQuoteImpl instance) =>
    <String, dynamic>{
      'fromCountryId': instance.fromCountryId,
      'fromCountryName': instance.fromCountryName,
      'fromCurrency': instance.fromCurrency,
      'fromCurrencySymbol': instance.fromCurrencySymbol,
      'toCountryId': instance.toCountryId,
      'toCountryName': instance.toCountryName,
      'toCurrency': instance.toCurrency,
      'toCurrencySymbol': instance.toCurrencySymbol,
      'senderAmount': instance.senderAmount,
      'receiverAmount': instance.receiverAmount,
      'exchangeRate': instance.exchangeRate,
      'inverseRate': instance.inverseRate,
      'feeAmount': instance.feeAmount,
      'feeIncluded': instance.feeIncluded,
      'totalToPay': instance.totalToPay,
      'breakdown': instance.breakdown,
      'rateExpiresAt': instance.rateExpiresAt,
      'estimatedDelivery': instance.estimatedDelivery,
    };

_$TransferMethodsResponseImpl _$$TransferMethodsResponseImplFromJson(
  Map<String, dynamic> json,
) => _$TransferMethodsResponseImpl(
  fromCountry: CountryWithMethods.fromJson(
    json['fromCountry'] as Map<String, dynamic>,
  ),
  toCountry: CountryWithMethods.fromJson(
    json['toCountry'] as Map<String, dynamic>,
  ),
  paymentMethods: (json['paymentMethods'] as List<dynamic>)
      .map((e) => PaymentType.fromJson(e as Map<String, dynamic>))
      .toList(),
  receivingMethods: (json['receivingMethods'] as List<dynamic>)
      .map((e) => ReceivingType.fromJson(e as Map<String, dynamic>))
      .toList(),
  canTransfer: json['canTransfer'] as bool,
  message: json['message'] as String?,
);

Map<String, dynamic> _$$TransferMethodsResponseImplToJson(
  _$TransferMethodsResponseImpl instance,
) => <String, dynamic>{
  'fromCountry': instance.fromCountry,
  'toCountry': instance.toCountry,
  'paymentMethods': instance.paymentMethods,
  'receivingMethods': instance.receivingMethods,
  'canTransfer': instance.canTransfer,
  'message': instance.message,
};
