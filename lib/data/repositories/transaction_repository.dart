import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../core/api/api_client.dart';
import '../../core/api/api_exceptions.dart';
import '../models/finance_models.dart';

/// Repository pour gérer les transactions et les transferts.
///
/// Toutes les méthodes délèguent la gestion d'erreurs au helper [_guard]
/// qui garantit un traitement uniforme :
///   • [ApiException] → rethrow tel quel
///   • [DioException] → converti via [ApiException.fromDioError]
///   • Autre           → [ApiException] générique
class TransactionRepository {
  final ApiClient _apiClient;

  TransactionRepository({required ApiClient apiClient})
    : _apiClient = apiClient;

  // ============================================
  // TRANSFER FLOW
  // ============================================

  /// Étape 1 — Méthodes de paiement / réception disponibles.
  Future<TransferMethodsResponse> getTransferMethods({
    required String fromCountryId,
    required String toCountryId,
  }) => _guard('getTransferMethods', () async {
    final response = await _apiClient.get(
      '/transactions/methods',
      queryParameters: {
        'from_country_id': fromCountryId,
        'to_country_id': toCountryId,
      },
    );
    return TransferMethodsResponse.fromJson(response.data);
  });

  /// Étape 2 — Calcul du devis de transfert.
  Future<TransferQuote> calculateQuote({
    required String fromCountryId,
    required String toCountryId,
    required double amount,
    required bool includeFee,
  }) => _guard('calculateQuote', () async {
    final request = TransferQuoteRequest(
      fromCountryId: fromCountryId,
      toCountryId: toCountryId,
      amount: amount,
      includeFee: includeFee,
    );

    final response = await _apiClient.post(
      '/transactions/quote',
      data: request.toJson(),
    );

    return TransferQuote.fromJson(response.data as Map<String, dynamic>);
  });

  /// Étape 3 — Preview complet avant confirmation.
  Future<TransferPreviewResponse> getTransferPreview({
    required String fromCountryId,
    required String toCountryId,
    required double amount,
    required bool includeFee,
    required String paymentTypeId,
    required String receivingTypeId,
    required String recipientName,
    required String recipientPhone,
  }) => _guard('getTransferPreview', () async {
    final request = TransferPreviewRequest(
      fromCountryId: fromCountryId,
      toCountryId: toCountryId,
      amount: amount,
      includeFee: includeFee,
      paymentTypeId: paymentTypeId,
      receivingTypeId: receivingTypeId,
      recipientName: recipientName,
      recipientPhone: recipientPhone,
    );

    final response = await _apiClient.post(
      '/transactions/preview',
      data: request.toJson(),
    );

    return TransferPreviewResponse.fromJson(response.data);
  });

  /// Étape 4 — Création de la transaction.
  Future<Transaction> createTransaction(TransactionCreate transactionData) =>
      _guard('createTransaction', () async {
        final response = await _apiClient.post(
          '/transactions',
          data: transactionData.toJson(),
        );
        return Transaction.fromJson(response.data);
      });

  // ============================================
  // TRANSACTION MANAGEMENT
  // ============================================

  /// Liste paginée des transactions, avec filtre optionnel par statut.
  Future<List<Transaction>> getTransactions({
    int page = 1,
    int limit = 100,
    TransactionStatus? status,
  }) => _guard('getTransactions', () async {
    final response = await _apiClient.get(
      '/transactions/me',
      queryParameters: {
        'page': page,
        'limit': limit,
        if (status != null) 'status': status.apiValue,
      },
    );

    final List<dynamic> data = response.data;
    return data.map((json) => Transaction.fromJson(json)).toList();
  });

  /// Récupère une transaction par son ID.
  Future<Transaction> getTransactionById(String id) =>
      _guard('getTransactionById', () async {
        final response = await _apiClient.get('/transactions/$id');
        return Transaction.fromJson(response.data);
      });

  /// Récupère une transaction par sa référence.
  Future<Transaction> getTransactionByReference(String reference) =>
      _guard('getTransactionByReference', () async {
        final response = await _apiClient.get(
          '/transactions/reference/$reference',
        );
        return Transaction.fromJson(response.data);
      });

  // ============================================
  // ADDITIONAL ENDPOINTS
  // ============================================

  /// Estimation rapide (calculatrice).
  Future<Map<String, dynamic>> getQuickEstimate({
    required String fromCurrency,
    required String toCurrency,
    required double amount,
  }) => _guard('getQuickEstimate', () async {
    final response = await _apiClient.post(
      '/transactions/estimate',
      data: {
        'from_currency': fromCurrency,
        'to_currency': toCurrency,
        'amount': amount,
      },
    );
    return response.data;
  });

  /// Limites de transfert pour un corridor donné.
  Future<Map<String, dynamic>> getTransferLimits({
    required String fromCountryId,
    required String toCountryId,
  }) => _guard('getTransferLimits', () async {
    final response = await _apiClient.get(
      '/transactions/limits',
      queryParameters: {
        'from_country_id': fromCountryId,
        'to_country_id': toCountryId,
      },
    );
    return response.data;
  });

  // ============================================
  // CONFIRMATION & ANNULATION
  // ============================================

  /// Confirmer qu'un paiement a été effectué
  ///
  /// PATCH /transactions/{id}/confirm-payment
  ///
  /// Change le statut de la transaction de "pending" → "processing"
  Future<Transaction> confirmPayment(String transactionId) =>
      _guard('confirmPayment', () async {
        final response = await _apiClient.patch(
          '/transactions/$transactionId/confirm-payment',
        );
        return Transaction.fromJson(response.data);
      });

  /// Annuler une transaction
  ///
  /// PATCH /transactions/{id}/cancel
  ///
  /// Change le statut de la transaction de "pending" → "cancelled"
  Future<Transaction> cancelTransaction(String transactionId) =>
      _guard('cancelTransaction', () async {
        final response = await _apiClient.patch(
          '/transactions/$transactionId/cancel',
        );
        return Transaction.fromJson(response.data);
      });

  /// Vérifier le statut d'une transaction en temps réel
  ///
  /// GET /transactions/{id}/status
  ///
  /// Utile pour vérifier si le paiement a bien été traité
  Future<Map<String, dynamic>> getTransactionStatus(String transactionId) =>
      _guard('getTransactionStatus', () async {
        final response = await _apiClient.get(
          '/transactions/$transactionId/status',
        );
        return response.data as Map<String, dynamic>;
      });

  /// Obtenir les détails de paiement pour une transaction
  ///
  /// GET /transactions/{id}/payment-details
  ///
  /// Retourne les infos du compte à créditer selon la méthode de paiement
  Future<Map<String, dynamic>> getPaymentDetails(String transactionId) =>
      _guard('getPaymentDetails', () async {
        final response = await _apiClient.get(
          '/transactions/$transactionId/payment-details',
        );
        return response.data as Map<String, dynamic>;
      });

  // ============================================
  // HELPERS (PRIVATE)
  // ============================================

  /// Point unique de gestion d'erreurs pour toutes les opérations.
  ///
  /// 1. [ApiException] déjà typée → rethrow
  /// 2. [DioException]            → log + conversion
  /// 3. Toute autre exception     → log + ApiException générique
  Future<T> _guard<T>(String label, Future<T> Function() action) async {
    try {
      debugPrint('📡 [$label] Starting…');
      final result = await action();
      debugPrint('✅ [$label] Success');
      return result;
    } on ApiException {
      rethrow;
    } on DioException catch (e) {
      _logDio(label, e);
      throw ApiException.fromDioError(e);
    } catch (e, st) {
      debugPrint('❌ [$label] Unexpected: $e');
      debugPrintStack(stackTrace: st);
      throw const ApiException(
        message: 'Erreur inattendue',
        type: ApiErrorType.unknown,
        isRetryable: false,
      );
    }
  }

  void _logDio(String label, DioException e) {
    final status = e.response?.statusCode;
    final hasBody = e.response?.data != null;
    debugPrint('❌ [$label] DioException type=${e.type} status=$status');
    debugPrint(
      hasBody
          ? '❌ [$label] body=${e.response?.data}'
          : '❌ [$label] message=${e.message}',
    );
  }

  /// Mapping explicite du JSON quote → [TransferQuote].
  TransferQuote _mapQuoteFromJson(Map<String, dynamic> json) {
    return TransferQuote(
      senderAmount: (json['sender_amount'] as num).toDouble(),
      feeAmount: (json['fee_amount'] as num).toDouble(),
      totalToPay: (json['total_to_pay'] as num).toDouble(),
      receiverAmount: (json['receiver_amount'] as num).toDouble(),
      exchangeRate: (json['exchange_rate'] as num).toDouble(),
      fromCurrencyCode: json['from_currency'] as String,
      toCurrencyCode: json['to_currency'] as String,
      fromCurrencySymbol: json['from_currency_symbol'] as String,
      toCurrencySymbol: json['to_currency_symbol'] as String,
      feeIncluded: json['fee_included'] as bool,
      estimatedDelivery: json['estimated_delivery'] as String?,
    );
  }
}
