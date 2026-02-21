import 'package:flutter/foundation.dart';

import '../../core/api/api_client.dart';
import '../../core/api/api_exceptions.dart';
import '../models/finance_models.dart';

/// Repository pour gérer les taux de change et conversions
class ExchangeRateRepository {
  final ApiClient _apiClient;

  ExchangeRateRepository({required ApiClient apiClient})
    : _apiClient = apiClient;

  // ========== EXCHANGE RATES ==========

  /// Récupérer tous les taux de change
  Future<List<ExchangeRate>> getExchangeRates() async {
    try {
      final response = await _apiClient.get(
        '/exchange-rates/public',
        useCache: true,
      );

      debugPrint('Get exchange rates response: ${response.data}');

      final data = response.data as List<dynamic>;
      return data
          .map((json) => ExchangeRate.fromJson(json as Map<String, dynamic>))
          .toList();
    } on ApiException {
      rethrow;
    } catch (e) {
      debugPrint('Unexpected get exchange rates error: $e');
      throw const ApiException(
        message: 'Impossible de récupérer les taux de change',
        type: ApiErrorType.unknown,
      );
    }
  }

  /// Récupérer les détails d'un taux de change
  Future<ExchangeRateDetail> getExchangeRateDetail(String id) async {
    try {
      final response = await _apiClient.get(
        '/exchange-rates/$id',
        useCache: true,
      );

      debugPrint('Get exchange rate detail response: ${response.data}');
      return ExchangeRateDetail.fromJson(response.data as Map<String, dynamic>);
    } on ApiException {
      rethrow;
    } catch (e) {
      debugPrint('Unexpected get exchange rate detail error: $e');
      throw const ApiException(
        message: 'Impossible de récupérer le taux de change',
        type: ApiErrorType.unknown,
      );
    }
  }

  // ========== CONVERSION ==========

  /// Convertir un montant entre deux devises (POST - recommandé)
  Future<ConversionResponse> convertCurrency({
    required String fromCurrency,
    required String toCurrency,
    double? sendAmount,
    double? receiveAmount,
  }) async {
    try {
      final request = ConversionRequest(
        fromCurrency: fromCurrency,
        toCurrency: toCurrency,
        sendAmount: sendAmount,
        receiveAmount: receiveAmount,
      );

      final response = await _apiClient.post(
        '/exchange-rates/convert',
        data: request.toJson(),
      );

      debugPrint('Convert currency response: ${response.data}');
      return ConversionResponse.fromJson(response.data as Map<String, dynamic>);
    } on ApiException {
      rethrow;
    } catch (e) {
      debugPrint('Unexpected convert currency error: $e');
      throw const ApiException(
        message: 'Impossible de convertir le montant',
        type: ApiErrorType.unknown,
      );
    }
  }

  /// Obtenir le taux de change entre deux devises
  Future<ExchangeRateInfo> getExchangeRateInfo({
    required String fromCurrency,
    required String toCurrency,
  }) async {
    try {
      final response = await _apiClient.get(
        '/exchange-rates/rate',
        queryParameters: {
          'from_currency': fromCurrency,
          'to_currency': toCurrency,
        },
        useCache: true,
      );

      debugPrint('Get exchange rate info response: ${response.data}');
      return ExchangeRateInfo.fromJson(response.data as Map<String, dynamic>);
    } on ApiException {
      rethrow;
    } catch (e) {
      debugPrint('Unexpected get exchange rate info error: $e');
      throw const ApiException(
        message: 'Impossible de récupérer le taux de change',
        type: ApiErrorType.unknown,
      );
    }
  }

  // ========== HELPER METHODS ==========

  /// Convertir en spécifiant le montant à envoyer
  Future<ConversionResponse> convertSendAmount({
    required String fromCurrency,
    required String toCurrency,
    required double sendAmount,
  }) async {
    return convertCurrency(
      fromCurrency: fromCurrency,
      toCurrency: toCurrency,
      sendAmount: sendAmount,
    );
  }

  /// Convertir en spécifiant le montant à recevoir
  Future<ConversionResponse> convertReceiveAmount({
    required String fromCurrency,
    required String toCurrency,
    required double receiveAmount,
  }) async {
    return convertCurrency(
      fromCurrency: fromCurrency,
      toCurrency: toCurrency,
      receiveAmount: receiveAmount,
    );
  }

  /// Calculer rapidement une conversion (utilise le cache)
  Future<double> quickConvert({
    required String fromCurrency,
    required String toCurrency,
    required double amount,
  }) async {
    final conversion = await convertSendAmount(
      fromCurrency: fromCurrency,
      toCurrency: toCurrency,
      sendAmount: amount,
    );
    return conversion.receiveAmount;
  }

  /// Obtenir le taux de change simple (nombre)
  Future<double> getRate({
    required String fromCurrency,
    required String toCurrency,
  }) async {
    final rateInfo = await getExchangeRateInfo(
      fromCurrency: fromCurrency,
      toCurrency: toCurrency,
    );
    return rateInfo.rate;
  }

  /// Vérifier si un taux de change existe
  Future<bool> exchangeRateExists({
    required String fromCurrency,
    required String toCurrency,
  }) async {
    try {
      await getExchangeRateInfo(
        fromCurrency: fromCurrency,
        toCurrency: toCurrency,
      );
      return true;
    } on ApiException catch (e) {
      if (e.type == ApiErrorType.notFound) {
        return false;
      }
      rethrow;
    }
  }

  /// Obtenir les paires de devises disponibles
  Future<List<Map<String, String>>> getAvailablePairs() async {
    try {
      final rates = await getExchangeRates();
      return rates.map((rate) {
        return {'from': rate.fromCurrency, 'to': rate.toCurrency};
      }).toList();
    } catch (e) {
      debugPrint('Error getting available pairs: $e');
      return [];
    }
  }
}
