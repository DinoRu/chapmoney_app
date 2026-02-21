import 'package:flutter/foundation.dart';

import '../../core/api/api_client.dart';
import '../../core/api/api_exceptions.dart';
import '../models/finance_models.dart';

/// Repository pour gérer les devises
class CurrencyRepository {
  final ApiClient _apiClient;

  CurrencyRepository({required ApiClient apiClient}) : _apiClient = apiClient;

  // ========== CRUD OPERATIONS ==========

  /// Récupérer toutes les devises
  Future<List<Currency>> getCurrencies({
    String? search,
    String? code,
    int limit = 100,
    int offset = 0,
    bool useCache = true,
  }) async {
    try {
      final queryParams = <String, dynamic>{};

      if (search != null) queryParams['search'] = search;
      if (code != null) queryParams['code'] = code;
      queryParams['limit'] = limit;
      queryParams['offset'] = offset;

      final response = await _apiClient.get(
        '/currency',
        queryParameters: queryParams,
        useCache: useCache,
      );

      debugPrint('Get currencies response: ${response.data}');

      final data = response.data as List<dynamic>;
      return data
          .map((json) => Currency.fromJson(json as Map<String, dynamic>))
          .toList();
    } on ApiException {
      rethrow;
    } catch (e) {
      debugPrint('Unexpected get currencies error: $e');
      throw const ApiException(
        message: 'Impossible de récupérer les devises',
        type: ApiErrorType.unknown,
      );
    }
  }

  /// Récupérer une devise par son ID
  Future<Currency> getCurrency(String id) async {
    try {
      final response = await _apiClient.get('/currency/$id', useCache: true);

      debugPrint('Get currency response: ${response.data}');
      return Currency.fromJson(response.data as Map<String, dynamic>);
    } on ApiException {
      rethrow;
    } catch (e) {
      debugPrint('Unexpected get currency error: $e');
      throw const ApiException(
        message: 'Impossible de récupérer la devise',
        type: ApiErrorType.unknown,
      );
    }
  }

  /// Récupérer une devise par son code
  Future<Currency> getCurrencyByCode(String code) async {
    try {
      final response = await _apiClient.get(
        '/currency/code/$code',
        useCache: true,
      );

      debugPrint('Get currency by code response: ${response.data}');
      return Currency.fromJson(response.data as Map<String, dynamic>);
    } on ApiException {
      rethrow;
    } catch (e) {
      debugPrint('Unexpected get currency by code error: $e');
      throw ApiException(
        message: 'Impossible de récupérer la devise $code',
        type: ApiErrorType.unknown,
      );
    }
  }

  /// Obtenir le nombre total de devises
  Future<int> getCurrenciesCount() async {
    try {
      final response = await _apiClient.get('/currency/count', useCache: true);

      debugPrint('Get currencies count response: ${response.data}');
      return (response.data as Map<String, dynamic>)['total'] as int;
    } on ApiException {
      rethrow;
    } catch (e) {
      debugPrint('Unexpected get currencies count error: $e');
      throw const ApiException(
        message: 'Impossible de compter les devises',
        type: ApiErrorType.unknown,
      );
    }
  }

  /// Obtenir la liste des devises supportées (les plus courantes)
  Future<List<Map<String, dynamic>>> getSupportedCurrencies() async {
    try {
      final response = await _apiClient.get(
        '/currency/supported/list',
        useCache: true,
      );

      debugPrint('Get supported currencies response: ${response.data}');
      return (response.data as List<dynamic>)
          .cast<Map<String, dynamic>>()
          .toList();
    } on ApiException {
      rethrow;
    } catch (e) {
      debugPrint('Unexpected get supported currencies error: $e');
      throw const ApiException(
        message: 'Impossible de récupérer les devises supportées',
        type: ApiErrorType.unknown,
      );
    }
  }

  /// Créer plusieurs devises en batch
  Future<Map<String, dynamic>> createMultipleCurrencies(
    List<String> currencyCodes,
  ) async {
    try {
      final response = await _apiClient.post(
        '/currency/batch/create',
        data: currencyCodes,
      );

      debugPrint('Create multiple currencies response: ${response.data}');

      // Invalider le cache après création
      _apiClient.clearCache();

      return response.data as Map<String, dynamic>;
    } on ApiException {
      rethrow;
    } catch (e) {
      debugPrint('Unexpected create multiple currencies error: $e');
      throw const ApiException(
        message: 'Impossible de créer les devises',
        type: ApiErrorType.unknown,
      );
    }
  }

  // ========== HELPER METHODS ==========

  /// Vérifier si une devise existe
  Future<bool> currencyExists(String code) async {
    try {
      await getCurrencyByCode(code);
      return true;
    } on ApiException catch (e) {
      if (e.type == ApiErrorType.notFound) {
        return false;
      }
      rethrow;
    }
  }

  /// Rechercher des devises
  Future<List<Currency>> searchCurrencies(String query) async {
    return getCurrencies(search: query, useCache: false);
  }
}
