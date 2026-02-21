import 'package:freezed_annotation/freezed_annotation.dart';

import 'country_models.dart';
import 'finance_models.dart';

part 'transfer_models.freezed.dart';
part 'transfer_models.g.dart';

// ============================================
// TRANSFER QUOTE
// ============================================

@freezed
class TransferQuote with _$TransferQuote {
  const factory TransferQuote({
    required String fromCountryId,
    required String fromCountryName,
    required String fromCurrency,
    required String fromCurrencySymbol,
    required String toCountryId,
    required String toCountryName,
    required String toCurrency,
    required String toCurrencySymbol,
    required double senderAmount,
    required double receiverAmount,
    required double exchangeRate,
    required double inverseRate,
    required double feeAmount,
    required bool feeIncluded,
    required double totalToPay,
    required Map<String, dynamic> breakdown,
    String? rateExpiresAt,
    String? estimatedDelivery,
  }) = _TransferQuote;

  factory TransferQuote.fromJson(Map<String, dynamic> json) =>
      _$TransferQuoteFromJson(json);
}

// ============================================
// TRANSFER METHODS RESPONSE
// ============================================

@freezed
class TransferMethodsResponse with _$TransferMethodsResponse {
  const factory TransferMethodsResponse({
    required CountryWithMethods fromCountry,
    required CountryWithMethods toCountry,
    required List<PaymentType> paymentMethods,
    required List<ReceivingType> receivingMethods,
    required bool canTransfer,
    String? message,
  }) = _TransferMethodsResponse;

  factory TransferMethodsResponse.fromJson(Map<String, dynamic> json) =>
      _$TransferMethodsResponseFromJson(json);
}
