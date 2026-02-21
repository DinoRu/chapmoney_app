// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'finance_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CurrencyImpl _$$CurrencyImplFromJson(Map<String, dynamic> json) =>
    _$CurrencyImpl(
      id: json['id'] as String,
      code: json['code'] as String,
      name: json['name'] as String,
      symbol: json['symbol'] as String,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$CurrencyImplToJson(_$CurrencyImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'name': instance.name,
      'symbol': instance.symbol,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_$ExchangeRateImpl _$$ExchangeRateImplFromJson(Map<String, dynamic> json) =>
    _$ExchangeRateImpl(
      id: json['id'] as String,
      fromCurrency: json['from_currency'] as String,
      toCurrency: json['to_currency'] as String,
      rate: (json['rate'] as num).toDouble(),
    );

Map<String, dynamic> _$$ExchangeRateImplToJson(_$ExchangeRateImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'from_currency': instance.fromCurrency,
      'to_currency': instance.toCurrency,
      'rate': instance.rate,
    };

_$ExchangeRateDetailImpl _$$ExchangeRateDetailImplFromJson(
  Map<String, dynamic> json,
) => _$ExchangeRateDetailImpl(
  id: json['id'] as String,
  fromCurrencyId: json['from_currency_id'] as String,
  toCurrencyId: json['to_currency_id'] as String,
  rate: (json['rate'] as num).toDouble(),
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$$ExchangeRateDetailImplToJson(
  _$ExchangeRateDetailImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'from_currency_id': instance.fromCurrencyId,
  'to_currency_id': instance.toCurrencyId,
  'rate': instance.rate,
  'createdAt': instance.createdAt?.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
};

_$ConversionRequestImpl _$$ConversionRequestImplFromJson(
  Map<String, dynamic> json,
) => _$ConversionRequestImpl(
  fromCurrency: json['from_currency'] as String,
  toCurrency: json['to_currency'] as String,
  sendAmount: (json['send_amount'] as num?)?.toDouble(),
  receiveAmount: (json['receive_amount'] as num?)?.toDouble(),
);

Map<String, dynamic> _$$ConversionRequestImplToJson(
  _$ConversionRequestImpl instance,
) => <String, dynamic>{
  'from_currency': instance.fromCurrency,
  'to_currency': instance.toCurrency,
  'send_amount': instance.sendAmount,
  'receive_amount': instance.receiveAmount,
};

_$ConversionResponseImpl _$$ConversionResponseImplFromJson(
  Map<String, dynamic> json,
) => _$ConversionResponseImpl(
  fromCurrency: json['from_currency'] as String,
  toCurrency: json['to_currency'] as String,
  sendAmount: (json['send_amount'] as num).toDouble(),
  receiveAmount: (json['receive_amount'] as num).toDouble(),
  exchangeRate: (json['exchange_rate'] as num).toDouble(),
  conversionType: $enumDecode(_$ConversionTypeEnumMap, json['conversion_type']),
  timestamp: json['timestamp'] == null
      ? null
      : DateTime.parse(json['timestamp'] as String),
);

Map<String, dynamic> _$$ConversionResponseImplToJson(
  _$ConversionResponseImpl instance,
) => <String, dynamic>{
  'from_currency': instance.fromCurrency,
  'to_currency': instance.toCurrency,
  'send_amount': instance.sendAmount,
  'receive_amount': instance.receiveAmount,
  'exchange_rate': instance.exchangeRate,
  'conversion_type': _$ConversionTypeEnumMap[instance.conversionType]!,
  'timestamp': instance.timestamp?.toIso8601String(),
};

const _$ConversionTypeEnumMap = {
  ConversionType.send: 'send',
  ConversionType.receive: 'receive',
};

_$ExchangeRateInfoImpl _$$ExchangeRateInfoImplFromJson(
  Map<String, dynamic> json,
) => _$ExchangeRateInfoImpl(
  fromCurrency: json['from_currency'] as String,
  toCurrency: json['to_currency'] as String,
  rate: (json['rate'] as num).toDouble(),
  lastUpdated: json['last_updated'] == null
      ? null
      : DateTime.parse(json['last_updated'] as String),
);

Map<String, dynamic> _$$ExchangeRateInfoImplToJson(
  _$ExchangeRateInfoImpl instance,
) => <String, dynamic>{
  'from_currency': instance.fromCurrency,
  'to_currency': instance.toCurrency,
  'rate': instance.rate,
  'last_updated': instance.lastUpdated?.toIso8601String(),
};

_$TransactionImpl _$$TransactionImplFromJson(Map<String, dynamic> json) =>
    _$TransactionImpl(
      id: json['id'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      status: $enumDecode(_$TransactionStatusEnumMap, json['status']),
      reference: json['reference'] as String,
      senderCountry: json['sender_country'] as String,
      senderCurrency: json['sender_currency'] as String,
      senderAmount: (json['sender_amount'] as num).toInt(),
      receiverCountry: json['receiver_country'] as String,
      receiverCurrency: json['receiver_currency'] as String,
      receiverAmount: (json['receiver_amount'] as num).toInt(),
      conversionRate: (json['conversion_rate'] as num).toDouble(),
      paymentMethod: json['payment_method'] as String,
      recipientName: json['recipient_name'] as String,
      recipientPhone: json['recipient_phone'] as String,
      receivingMethod: json['receiving_method'] as String,
      includeFee: json['include_fee'] as bool,
      feeAmount: (json['fee_amount'] as num).toInt(),
    );

Map<String, dynamic> _$$TransactionImplToJson(_$TransactionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'timestamp': instance.timestamp.toIso8601String(),
      'status': _$TransactionStatusEnumMap[instance.status]!,
      'reference': instance.reference,
      'sender_country': instance.senderCountry,
      'sender_currency': instance.senderCurrency,
      'sender_amount': instance.senderAmount,
      'receiver_country': instance.receiverCountry,
      'receiver_currency': instance.receiverCurrency,
      'receiver_amount': instance.receiverAmount,
      'conversion_rate': instance.conversionRate,
      'payment_method': instance.paymentMethod,
      'recipient_name': instance.recipientName,
      'recipient_phone': instance.recipientPhone,
      'receiving_method': instance.receivingMethod,
      'include_fee': instance.includeFee,
      'fee_amount': instance.feeAmount,
    };

const _$TransactionStatusEnumMap = {
  TransactionStatus.completed: 'COMPLETED',
  TransactionStatus.fundsDeposited: 'FUNDS_DEPOSITED',
  TransactionStatus.inProgress: 'IN_PROGRESS',
  TransactionStatus.expired: 'EXPIRED',
  TransactionStatus.cancelled: 'CANCELLED',
};

_$TransactionCreateImpl _$$TransactionCreateImplFromJson(
  Map<String, dynamic> json,
) => _$TransactionCreateImpl(
  senderCountry: json['sender_country'] as String,
  senderCurrency: json['sender_currency'] as String,
  senderAmount: (json['sender_amount'] as num).toInt(),
  receiverCountry: json['receiver_country'] as String,
  receiverCurrency: json['receiver_currency'] as String,
  receiverAmount: (json['receiver_amount'] as num).toInt(),
  conversionRate: (json['conversion_rate'] as num).toDouble(),
  paymentMethod: json['payment_method'] as String,
  recipientName: json['recipient_name'] as String,
  recipientPhone: json['recipient_phone'] as String,
  receivingMethod: json['receiving_method'] as String,
  includeFee: json['include_fee'] as bool? ?? false,
  feeAmount: (json['fee_amount'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$TransactionCreateImplToJson(
  _$TransactionCreateImpl instance,
) => <String, dynamic>{
  'sender_country': instance.senderCountry,
  'sender_currency': instance.senderCurrency,
  'sender_amount': instance.senderAmount,
  'receiver_country': instance.receiverCountry,
  'receiver_currency': instance.receiverCurrency,
  'receiver_amount': instance.receiverAmount,
  'conversion_rate': instance.conversionRate,
  'payment_method': instance.paymentMethod,
  'recipient_name': instance.recipientName,
  'recipient_phone': instance.recipientPhone,
  'receiving_method': instance.receivingMethod,
  'include_fee': instance.includeFee,
  'fee_amount': instance.feeAmount,
};

_$TransferQuoteImpl _$$TransferQuoteImplFromJson(Map<String, dynamic> json) =>
    _$TransferQuoteImpl(
      senderAmount: (json['sender_amount'] as num).toDouble(),
      feeAmount: (json['fee_amount'] as num).toDouble(),
      totalToPay: (json['total_to_pay'] as num).toDouble(),
      receiverAmount: (json['receiver_amount'] as num).toDouble(),
      exchangeRate: (json['exchange_rate'] as num).toDouble(),
      fromCurrencyCode: json['from_currency_code'] as String,
      toCurrencyCode: json['to_currency_code'] as String,
      fromCurrencySymbol: json['from_currency_symbol'] as String,
      toCurrencySymbol: json['to_currency_symbol'] as String,
      feeIncluded: json['fee_included'] as bool,
      estimatedDelivery: json['estimated_delivery'] as String?,
    );

Map<String, dynamic> _$$TransferQuoteImplToJson(_$TransferQuoteImpl instance) =>
    <String, dynamic>{
      'sender_amount': instance.senderAmount,
      'fee_amount': instance.feeAmount,
      'total_to_pay': instance.totalToPay,
      'receiver_amount': instance.receiverAmount,
      'exchange_rate': instance.exchangeRate,
      'from_currency_code': instance.fromCurrencyCode,
      'to_currency_code': instance.toCurrencyCode,
      'from_currency_symbol': instance.fromCurrencySymbol,
      'to_currency_symbol': instance.toCurrencySymbol,
      'fee_included': instance.feeIncluded,
      'estimated_delivery': instance.estimatedDelivery,
    };

_$TransferQuoteRequestImpl _$$TransferQuoteRequestImplFromJson(
  Map<String, dynamic> json,
) => _$TransferQuoteRequestImpl(
  fromCountryId: json['from_country_id'] as String,
  toCountryId: json['to_country_id'] as String,
  amount: (json['amount'] as num).toDouble(),
  includeFee: json['include_fee'] as bool,
);

Map<String, dynamic> _$$TransferQuoteRequestImplToJson(
  _$TransferQuoteRequestImpl instance,
) => <String, dynamic>{
  'from_country_id': instance.fromCountryId,
  'to_country_id': instance.toCountryId,
  'amount': instance.amount,
  'include_fee': instance.includeFee,
};

_$TransferMethodsResponseImpl _$$TransferMethodsResponseImplFromJson(
  Map<String, dynamic> json,
) => _$TransferMethodsResponseImpl(
  paymentMethods: (json['payment_methods'] as List<dynamic>)
      .map((e) => PaymentType.fromJson(e as Map<String, dynamic>))
      .toList(),
  receivingMethods: (json['receiving_methods'] as List<dynamic>)
      .map((e) => ReceivingType.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$$TransferMethodsResponseImplToJson(
  _$TransferMethodsResponseImpl instance,
) => <String, dynamic>{
  'payment_methods': instance.paymentMethods,
  'receiving_methods': instance.receivingMethods,
};

_$TransferPreviewRequestImpl _$$TransferPreviewRequestImplFromJson(
  Map<String, dynamic> json,
) => _$TransferPreviewRequestImpl(
  fromCountryId: json['from_country_id'] as String,
  toCountryId: json['to_country_id'] as String,
  amount: (json['amount'] as num).toDouble(),
  includeFee: json['include_fee'] as bool? ?? false,
  paymentTypeId: json['payment_type_id'] as String,
  receivingTypeId: json['receiving_type_id'] as String,
  recipientName: json['recipient_name'] as String,
  recipientPhone: json['recipient_phone'] as String,
);

Map<String, dynamic> _$$TransferPreviewRequestImplToJson(
  _$TransferPreviewRequestImpl instance,
) => <String, dynamic>{
  'from_country_id': instance.fromCountryId,
  'to_country_id': instance.toCountryId,
  'amount': instance.amount,
  'include_fee': instance.includeFee,
  'payment_type_id': instance.paymentTypeId,
  'receiving_type_id': instance.receivingTypeId,
  'recipient_name': instance.recipientName,
  'recipient_phone': instance.recipientPhone,
};

_$TransferPreviewResponseImpl _$$TransferPreviewResponseImplFromJson(
  Map<String, dynamic> json,
) => _$TransferPreviewResponseImpl(
  fromCountryId: json['from_country_id'] as String,
  fromCountryName: json['from_country_name'] as String,
  fromCurrency: json['from_currency'] as String,
  fromCurrencySymbol: json['from_currency_symbol'] as String,
  toCountryId: json['to_country_id'] as String,
  toCountryName: json['to_country_name'] as String,
  toCurrency: json['to_currency'] as String,
  toCurrencySymbol: json['to_currency_symbol'] as String,
  senderAmount: (json['sender_amount'] as num).toDouble(),
  receiverAmount: (json['receiver_amount'] as num).toDouble(),
  exchangeRate: (json['exchange_rate'] as num).toDouble(),
  feeValue: (json['fee_value'] as num).toDouble(),
  feeIncluded: json['fee_included'] as bool,
  totalToPay: (json['total_to_pay'] as num).toDouble(),
  recipientName: json['recipient_name'] as String,
  recipientPhone: json['recipient_phone'] as String,
  paymentMethod: json['payment_method'] as String,
  receivingMethod: json['receiving_method'] as String,
  paymentInstructions: PaymentInstructions.fromJson(
    json['payment_instructions'] as Map<String, dynamic>,
  ),
  breakdown: json['breakdown'] as Map<String, dynamic>,
);

Map<String, dynamic> _$$TransferPreviewResponseImplToJson(
  _$TransferPreviewResponseImpl instance,
) => <String, dynamic>{
  'from_country_id': instance.fromCountryId,
  'from_country_name': instance.fromCountryName,
  'from_currency': instance.fromCurrency,
  'from_currency_symbol': instance.fromCurrencySymbol,
  'to_country_id': instance.toCountryId,
  'to_country_name': instance.toCountryName,
  'to_currency': instance.toCurrency,
  'to_currency_symbol': instance.toCurrencySymbol,
  'sender_amount': instance.senderAmount,
  'receiver_amount': instance.receiverAmount,
  'exchange_rate': instance.exchangeRate,
  'fee_value': instance.feeValue,
  'fee_included': instance.feeIncluded,
  'total_to_pay': instance.totalToPay,
  'recipient_name': instance.recipientName,
  'recipient_phone': instance.recipientPhone,
  'payment_method': instance.paymentMethod,
  'receiving_method': instance.receivingMethod,
  'payment_instructions': instance.paymentInstructions,
  'breakdown': instance.breakdown,
};

_$TransferBreakdownImpl _$$TransferBreakdownImplFromJson(
  Map<String, dynamic> json,
) => _$TransferBreakdownImpl(
  youSend: json['you_send'] as String,
  fee: json['fee'] as String,
  feeIncluded: json['fee_included'] as bool,
  totalToPay: json['total_to_pay'] as String,
  exchangeRate: json['exchange_rate'] as String,
  theyReceive: json['they_receive'] as String,
);

Map<String, dynamic> _$$TransferBreakdownImplToJson(
  _$TransferBreakdownImpl instance,
) => <String, dynamic>{
  'you_send': instance.youSend,
  'fee': instance.fee,
  'fee_included': instance.feeIncluded,
  'total_to_pay': instance.totalToPay,
  'exchange_rate': instance.exchangeRate,
  'they_receive': instance.theyReceive,
};

_$PaymentInstructionsImpl _$$PaymentInstructionsImplFromJson(
  Map<String, dynamic> json,
) => _$PaymentInstructionsImpl(
  paymentType: json['type'] as String,
  ownerFullName: json['owner_name'] as String,
  accountNumber: json['account_number'] as String?,
  phoneNumber: json['phone_number'] as String?,
);

Map<String, dynamic> _$$PaymentInstructionsImplToJson(
  _$PaymentInstructionsImpl instance,
) => <String, dynamic>{
  'type': instance.paymentType,
  'owner_name': instance.ownerFullName,
  'account_number': instance.accountNumber,
  'phone_number': instance.phoneNumber,
};
