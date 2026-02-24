import 'package:chapmoney/data/models/country_models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'finance_models.freezed.dart';
part 'finance_models.g.dart';

// ========== CURRENCY ==========

@freezed
class Currency with _$Currency {
  const factory Currency({
    required String id,
    required String code,
    required String name,
    required String symbol,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _Currency;

  factory Currency.fromJson(Map<String, dynamic> json) =>
      _$CurrencyFromJson(json);
}

// ========== EXCHANGE RATE ==========

@freezed
class ExchangeRate with _$ExchangeRate {
  const factory ExchangeRate({
    required String id,
    @JsonKey(name: 'from_currency') required String fromCurrency,
    @JsonKey(name: 'to_currency') required String toCurrency,
    required double rate,
  }) = _ExchangeRate;

  factory ExchangeRate.fromJson(Map<String, dynamic> json) =>
      _$ExchangeRateFromJson(json);
}

@freezed
class ExchangeRateDetail with _$ExchangeRateDetail {
  const factory ExchangeRateDetail({
    required String id,
    @JsonKey(name: 'from_currency_id') required String fromCurrencyId,
    @JsonKey(name: 'to_currency_id') required String toCurrencyId,
    required double rate,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ExchangeRateDetail;

  factory ExchangeRateDetail.fromJson(Map<String, dynamic> json) =>
      _$ExchangeRateDetailFromJson(json);
}

// ========== CONVERSION ==========

enum ConversionType {
  @JsonValue('send')
  send,
  @JsonValue('receive')
  receive,
}

@freezed
class ConversionRequest with _$ConversionRequest {
  const factory ConversionRequest({
    @JsonKey(name: 'from_currency') required String fromCurrency,
    @JsonKey(name: 'to_currency') required String toCurrency,
    @JsonKey(name: 'send_amount') double? sendAmount,
    @JsonKey(name: 'receive_amount') double? receiveAmount,
  }) = _ConversionRequest;

  factory ConversionRequest.fromJson(Map<String, dynamic> json) =>
      _$ConversionRequestFromJson(json);
}

@freezed
class ConversionResponse with _$ConversionResponse {
  const factory ConversionResponse({
    @JsonKey(name: 'from_currency') required String fromCurrency,
    @JsonKey(name: 'to_currency') required String toCurrency,
    @JsonKey(name: 'send_amount') required double sendAmount,
    @JsonKey(name: 'receive_amount') required double receiveAmount,
    @JsonKey(name: 'exchange_rate') required double exchangeRate,
    @JsonKey(name: 'conversion_type') required ConversionType conversionType,
    DateTime? timestamp,
  }) = _ConversionResponse;

  const ConversionResponse._();

  factory ConversionResponse.fromJson(Map<String, dynamic> json) =>
      _$ConversionResponseFromJson(json);

  String get formattedSendAmount =>
      '${sendAmount.toStringAsFixed(2)} $fromCurrency';

  String get formattedReceiveAmount =>
      '${receiveAmount.toStringAsFixed(2)} $toCurrency';

  String get formattedRate =>
      '1 $fromCurrency = ${exchangeRate.toStringAsFixed(4)} $toCurrency';
}

@freezed
class ExchangeRateInfo with _$ExchangeRateInfo {
  const factory ExchangeRateInfo({
    @JsonKey(name: 'from_currency') required String fromCurrency,
    @JsonKey(name: 'to_currency') required String toCurrency,
    required double rate,
    @JsonKey(name: 'last_updated') DateTime? lastUpdated,
  }) = _ExchangeRateInfo;

  factory ExchangeRateInfo.fromJson(Map<String, dynamic> json) =>
      _$ExchangeRateInfoFromJson(json);
}

// ========== TRANSACTION ==========

enum TransactionStatus {
  @JsonValue('COMPLETED')
  completed,
  @JsonValue('FUNDS_DEPOSITED')
  fundsDeposited,
  @JsonValue('IN_PROGRESS')
  inProgress,
  @JsonValue('EXPIRED')
  expired,
  @JsonValue('CANCELLED')
  cancelled,
}

extension TransactionStatusExtension on TransactionStatus {
  String get displayName {
    switch (this) {
      case TransactionStatus.completed:
        return 'Effectuée';
      case TransactionStatus.fundsDeposited:
        return 'Dépôt confirmé';
      case TransactionStatus.inProgress:
        return 'En cours';
      case TransactionStatus.expired:
        return 'Expirée';
      case TransactionStatus.cancelled:
        return 'Annulée';
    }
  }

  String get emoji {
    switch (this) {
      case TransactionStatus.completed:
        return '✅';
      case TransactionStatus.fundsDeposited:
        return '💰';
      case TransactionStatus.inProgress:
        return '⏳';
      case TransactionStatus.expired:
        return '⏰';
      case TransactionStatus.cancelled:
        return '❌';
    }
  }

  /// Résout un status depuis la string renvoyée par le backend/WebSocket
  static TransactionStatus fromString(String value) {
    switch (value) {
      case 'Effectuée':
      case 'Terminée':
      case 'COMPLETED':
        return TransactionStatus.completed;
      case 'Dépôt confirmé':
      case 'FUNDS_DEPOSITED':
        return TransactionStatus.fundsDeposited;
      case 'En cours':
      case 'IN_PROGRESS':
        return TransactionStatus.inProgress;
      case 'Expirée':
      case 'EXPIRED':
        return TransactionStatus.expired;
      case 'Annulée':
      case 'CANCELLED':
        return TransactionStatus.cancelled;
      default:
        throw ArgumentError('Unknown TransactionStatus: $value');
    }
  }

  String get apiValue {
    switch (this) {
      case TransactionStatus.completed:
        return 'COMPLETED';
      case TransactionStatus.fundsDeposited:
        return 'FUNDS_DEPOSITED';
      case TransactionStatus.inProgress:
        return 'IN_PROGRESS';
      case TransactionStatus.expired:
        return 'EXPIRED';
      case TransactionStatus.cancelled:
        return 'CANCELLED';
    }
  }
}

@freezed
class Transaction with _$Transaction {
  const factory Transaction({
    required String id,
    required DateTime timestamp,
    required TransactionStatus status,
    required String reference,
    @JsonKey(name: 'sender_country') required String senderCountry,
    @JsonKey(name: 'sender_currency') required String senderCurrency,
    @JsonKey(name: 'sender_amount') required int senderAmount,
    @JsonKey(name: 'receiver_country') required String receiverCountry,
    @JsonKey(name: 'receiver_currency') required String receiverCurrency,
    @JsonKey(name: 'receiver_amount') required int receiverAmount,
    @JsonKey(name: 'conversion_rate') required double conversionRate,
    @JsonKey(name: 'payment_method') required String paymentMethod,
    @JsonKey(name: 'recipient_name') required String recipientName,
    @JsonKey(name: 'recipient_phone') required String recipientPhone,
    @JsonKey(name: 'receiving_method') required String receivingMethod,
    @JsonKey(name: 'include_fee') required bool includeFee,
    @JsonKey(name: 'fee_amount') required int feeAmount,
    // Le sender sera chargé séparément si nécessaire
  }) = _Transaction;

  const Transaction._();

  factory Transaction.fromJson(Map<String, dynamic> json) =>
      _$TransactionFromJson(json);

  String get formattedSenderAmount => '$senderAmount $senderCurrency';

  String get formattedReceiverAmount => '$receiverAmount $receiverCurrency';

  String get statusEmoji => status.emoji;

  String get statusDisplay => status.displayName;
}

@freezed
class TransactionCreate with _$TransactionCreate {
  const factory TransactionCreate({
    @JsonKey(name: 'sender_country') required String senderCountry,
    @JsonKey(name: 'sender_currency') required String senderCurrency,
    @JsonKey(name: 'sender_amount') required int senderAmount,
    @JsonKey(name: 'receiver_country') required String receiverCountry,
    @JsonKey(name: 'receiver_currency') required String receiverCurrency,
    @JsonKey(name: 'receiver_amount') required int receiverAmount,
    @JsonKey(name: 'conversion_rate') required double conversionRate,
    @JsonKey(name: 'payment_method') required String paymentMethod,
    @JsonKey(name: 'recipient_name') required String recipientName,
    @JsonKey(name: 'recipient_phone') required String recipientPhone,
    @JsonKey(name: 'receiving_method') required String receivingMethod,
    @JsonKey(name: 'include_fee') @Default(false) bool includeFee,
    @JsonKey(name: 'fee_amount') @Default(0) int feeAmount,
  }) = _TransactionCreate;

  factory TransactionCreate.fromJson(Map<String, dynamic> json) =>
      _$TransactionCreateFromJson(json);
}

// ============================================
// TRANSFER QUOTE
// ============================================

@freezed
class TransferQuote with _$TransferQuote {
  const factory TransferQuote({
    // Montants
    @JsonKey(name: 'sender_amount') required double senderAmount,
    @JsonKey(name: 'fee_amount') required double feeAmount,
    @JsonKey(name: 'total_to_pay') required double totalToPay,
    @JsonKey(name: 'receiver_amount') required double receiverAmount,

    // Taux de change
    @JsonKey(name: 'exchange_rate') required double exchangeRate,

    // Devises
    @JsonKey(name: 'from_currency_code') required String fromCurrencyCode,
    @JsonKey(name: 'to_currency_code') required String toCurrencyCode,
    @JsonKey(name: 'from_currency_symbol') required String fromCurrencySymbol,
    @JsonKey(name: 'to_currency_symbol') required String toCurrencySymbol,

    // Options
    @JsonKey(name: 'fee_included') required bool feeIncluded,

    // Informations additionnelles
    @JsonKey(name: 'estimated_delivery') String? estimatedDelivery,
  }) = _TransferQuote;

  factory TransferQuote.fromJson(Map<String, dynamic> json) =>
      _$TransferQuoteFromJson(json);
}

// ============================================
// TRANSFER QUOTE REQUEST
// ============================================

@freezed
class TransferQuoteRequest with _$TransferQuoteRequest {
  const factory TransferQuoteRequest({
    @JsonKey(name: 'from_country_id') required String fromCountryId,
    @JsonKey(name: 'to_country_id') required String toCountryId,
    required double amount,
    @JsonKey(name: 'include_fee') required bool includeFee,
  }) = _TransferQuoteRequest;

  factory TransferQuoteRequest.fromJson(Map<String, dynamic> json) =>
      _$TransferQuoteRequestFromJson(json);
}

// ============================================
// TRANSFER METHODS RESPONSE
// ============================================

@freezed
class TransferMethodsResponse with _$TransferMethodsResponse {
  const factory TransferMethodsResponse({
    @JsonKey(name: 'payment_methods') required List<PaymentType> paymentMethods,
    @JsonKey(name: 'receiving_methods')
    required List<ReceivingType> receivingMethods,
  }) = _TransferMethodsResponse;

  factory TransferMethodsResponse.fromJson(Map<String, dynamic> json) =>
      _$TransferMethodsResponseFromJson(json);
}

// ============================================
// TRANSFER PREVIEW REQUEST ⭐ NEW
// ============================================

@freezed
class TransferPreviewRequest with _$TransferPreviewRequest {
  const factory TransferPreviewRequest({
    @JsonKey(name: 'from_country_id') required String fromCountryId,
    @JsonKey(name: 'to_country_id') required String toCountryId,
    required double amount,
    @JsonKey(name: 'include_fee') @Default(false) bool includeFee,
    @JsonKey(name: 'payment_type_id') required String paymentTypeId,
    @JsonKey(name: 'receiving_type_id') required String receivingTypeId,
    @JsonKey(name: 'recipient_name') required String recipientName,
    @JsonKey(name: 'recipient_phone') required String recipientPhone,
  }) = _TransferPreviewRequest;

  factory TransferPreviewRequest.fromJson(Map<String, dynamic> json) =>
      _$TransferPreviewRequestFromJson(json);
}

// ============================================
// TRANSFER PREVIEW RESPONSE ⭐ NEW
// ============================================

@freezed
class TransferPreviewResponse with _$TransferPreviewResponse {
  const factory TransferPreviewResponse({
    // Informations pays et devises - Source
    @JsonKey(name: 'from_country_id') required String fromCountryId,
    @JsonKey(name: 'from_country_name') required String fromCountryName,
    @JsonKey(name: 'from_currency') required String fromCurrency,
    @JsonKey(name: 'from_currency_symbol') required String fromCurrencySymbol,

    // Informations pays et devises - Destination
    @JsonKey(name: 'to_country_id') required String toCountryId,
    @JsonKey(name: 'to_country_name') required String toCountryName,
    @JsonKey(name: 'to_currency') required String toCurrency,
    @JsonKey(name: 'to_currency_symbol') required String toCurrencySymbol,

    // Montants calculés
    @JsonKey(name: 'sender_amount') required double senderAmount,
    @JsonKey(name: 'receiver_amount') required double receiverAmount,
    @JsonKey(name: 'exchange_rate') required double exchangeRate,
    @JsonKey(name: 'fee_value') required double feeValue,
    @JsonKey(name: 'fee_included') required bool feeIncluded,
    @JsonKey(name: 'total_to_pay') required double totalToPay,

    // Informations destinataire
    @JsonKey(name: 'recipient_name') required String recipientName,
    @JsonKey(name: 'recipient_phone') required String recipientPhone,

    // Méthodes choisies
    @JsonKey(name: 'payment_method') required String paymentMethod,
    @JsonKey(name: 'receiving_method') required String receivingMethod,
    @JsonKey(name: 'payment_instructions')
    required PaymentInstructions paymentInstructions,

    // Détail pour affichage
    required Map<String, dynamic> breakdown,
  }) = _TransferPreviewResponse;

  const TransferPreviewResponse._();

  factory TransferPreviewResponse.fromJson(Map<String, dynamic> json) =>
      _$TransferPreviewResponseFromJson(json);

  // ============================================
  // GETTERS UTILITAIRES
  // ============================================

  /// Montant envoyé formaté
  String get formattedSenderAmount =>
      '${senderAmount.toStringAsFixed(2)} $fromCurrency';

  /// Montant reçu formaté
  String get formattedReceiverAmount =>
      '${receiverAmount.toStringAsFixed(2)} $toCurrency';

  /// Total à payer formaté
  String get formattedTotalToPay =>
      '${totalToPay.toStringAsFixed(2)} $fromCurrency';

  /// Frais formatés
  String get formattedFee => '${feeValue.toStringAsFixed(2)} $fromCurrency';

  /// Taux de change formaté
  String get formattedExchangeRate =>
      '1 $fromCurrency = ${exchangeRate.toStringAsFixed(4)} $toCurrency';

  /// Résumé du transfert pour affichage
  String get transferSummary =>
      'Envoyer $formattedSenderAmount → $recipientName recevra $formattedReceiverAmount';

  /// Type de frais (inclus ou ajouté)
  String get feeTypeDisplay => feeIncluded ? 'Frais inclus' : 'Frais ajoutés';

  /// Informations du breakdown
  String get breakdownYouSend => breakdown['you_send'] as String? ?? '';
  String get breakdownFee => breakdown['fee'] as String? ?? '';
  String get breakdownTotalToPay => breakdown['total_to_pay'] as String? ?? '';
  String get breakdownExchangeRate =>
      breakdown['exchange_rate'] as String? ?? '';
  String get breakdownTheyReceive => breakdown['they_receive'] as String? ?? '';

  /// Vérifie si le preview est valide pour créer une transaction
  bool get isValid {
    return recipientName.isNotEmpty &&
        recipientPhone.isNotEmpty &&
        paymentMethod.isNotEmpty &&
        receivingMethod.isNotEmpty &&
        senderAmount > 0 &&
        receiverAmount > 0;
  }

  /// Convertit le preview en données de création de transaction
  TransactionCreate toTransactionCreate() {
    if (!isValid) {
      throw StateError('Preview is not valid for creating transaction');
    }

    return TransactionCreate(
      senderCountry: fromCountryName,
      senderCurrency: fromCurrency,
      senderAmount: senderAmount.toInt(),
      receiverCountry: toCountryName,
      receiverCurrency: toCurrency,
      receiverAmount: receiverAmount.toInt(),
      conversionRate: exchangeRate,
      paymentMethod: paymentMethod,
      recipientName: recipientName,
      recipientPhone: recipientPhone,
      receivingMethod: receivingMethod,
      includeFee: feeIncluded,
      feeAmount: feeValue.toInt(),
    );
  }
}

// ============================================
// TRANSFER BREAKDOWN (Pour affichage détaillé)
// ============================================

@freezed
class TransferBreakdown with _$TransferBreakdown {
  const factory TransferBreakdown({
    @JsonKey(name: 'you_send') required String youSend,
    required String fee,
    @JsonKey(name: 'fee_included') required bool feeIncluded,
    @JsonKey(name: 'total_to_pay') required String totalToPay,
    @JsonKey(name: 'exchange_rate') required String exchangeRate,
    @JsonKey(name: 'they_receive') required String theyReceive,
  }) = _TransferBreakdown;

  factory TransferBreakdown.fromJson(Map<String, dynamic> json) =>
      _$TransferBreakdownFromJson(json);
}

@freezed
class PaymentInstructions with _$PaymentInstructions {
  const factory PaymentInstructions({
    @JsonKey(name: 'type') required String paymentType,
    @JsonKey(name: 'owner_name') required String ownerFullName,
    @JsonKey(name: 'account_number') String? accountNumber,
    @JsonKey(name: 'phone_number') String? phoneNumber,
  }) = _PaymentInstructions;

  factory PaymentInstructions.fromJson(Map<String, dynamic> json) =>
      _$PaymentInstructionsFromJson(json);
}
