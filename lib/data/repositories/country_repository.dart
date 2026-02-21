import 'package:chapmoney/core/api/api_client.dart';
import 'package:flutter/material.dart';

import '../models/country_models.dart';
import '../models/finance_models.dart';

class CountryRepository {
  final ApiClient _apiClient;
  CountryRepository({required ApiClient apiClient}) : _apiClient = apiClient;

  /// Get all countries with methods (payment_types & receiving_types)
  /// Corresponds to: GET /countries
  Future<List<CountryWithMethods>> getCountriesWithMethods({
    String? search,
    String? codeIso,
    String? currencyId,
    int limit = 100,
    int offset = 0,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'limit': limit,
        'offset': offset,
        'include_relations': true,
      };

      if (search != null) queryParams['search'] = search;
      if (codeIso != null) queryParams['code_iso'] = codeIso;
      if (currencyId != null) queryParams['currency_id'] = currencyId;

      final response = await _apiClient.get(
        '/country/with-methods/list',
        queryParameters: queryParams,
      );

      final data = response.data as List;
      final results = <CountryWithMethods>[];
      for (final item in data) {
        final map = item as Map<String, dynamic>;

        try {
          // Test parse Currency
          if (map['currency'] != null) {
            Currency.fromJson(map['currency'] as Map<String, dynamic>);
          }

          // Test parse PaymentTypes
          final pts = (map['payment_types'] as List?) ?? [];
          for (final pt in pts) {
            PaymentType.fromJson(pt as Map<String, dynamic>);
          }

          // Test parse ReceivingTypes
          final rts = (map['receiving_types'] as List?) ?? [];
          for (final rt in rts) {
            ReceivingType.fromJson(rt as Map<String, dynamic>);
          }

          results.add(CountryWithMethods.fromJson(map));
        } catch (e) {
          debugPrint('❌ Failed country id=${map['id']} name=${map['name']}');
          debugPrint('❌ Raw country: $map');
          rethrow;
        }
      }
      return results;
    } catch (e) {
      throw Exception('Erreur lors du chargement des pays: $e');
    }
  }

  /// Get countries by currency ID
  /// Corresponds to: GET /countries/currency/{currency_id}
  Future<List<CountryWithMethods>> getCountriesByCurrency({
    required String currencyId,
  }) async {
    try {
      final response = await _apiClient.get('/country/currency/$currencyId');

      final data = response.data as List;
      return data
          .map(
            (json) => CountryWithMethods.fromJson(json as Map<String, dynamic>),
          )
          .toList();
    } catch (e) {
      throw Exception('Erreur lors du chargement des pays par devise: $e');
    }
  }

  /// Get country by ID
  /// Corresponds to: GET /countries/{country_id}
  Future<CountryWithMethods> getCountryById({required String countryId}) async {
    try {
      final response = await _apiClient.get('/country/$countryId');

      return CountryWithMethods.fromJson(response.data as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Erreur lors du chargement du pays: $e');
    }
  }

  /// Get country by code ISO
  /// Corresponds to: GET /countries/code/{code_iso}
  Future<CountryWithMethods> getCountryByCode({required String codeIso}) async {
    try {
      final response = await _apiClient.get('/country/code/$codeIso');

      return CountryWithMethods.fromJson(response.data as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Erreur lors du chargement du pays par code: $e');
    }
  }

  /// Get simple list of countries (no relations)
  /// Corresponds to: GET /countries/simple/list
  //   Future<List<CountrySimple>> getCountriesSimple() async {
  //     try {
  //       final response = await _apiClient.get('/country/simple/list');

  //       final data = response.data as List;
  //       return data
  //           .map((json) => CountrySimple.fromJson(json as Map<String, dynamic>))
  //           .toList();
  //     } catch (e) {
  //       throw Exception('Erreur lors du chargement de la liste simple: $e');
  //     }
  //   }

  /// Get countries count
  /// Corresponds to: GET /countries/count
  Future<int> getCountriesCount({String? currencyId}) async {
    try {
      final queryParams = <String, dynamic>{};
      if (currencyId != null) queryParams['currency_id'] = currencyId;

      final response = await _apiClient.get(
        '/country/count',
        queryParameters: queryParams,
      );

      return response.data['total'] as int;
    } catch (e) {
      throw Exception('Erreur lors du comptage des pays: $e');
    }
  }

  /// Search countries with caching
  Future<List<CountryWithMethods>> searchCountries({
    required String query,
  }) async {
    if (query.isEmpty) {
      return getCountriesWithMethods();
    }

    return getCountriesWithMethods(search: query);
  }

  /// Get countries filtered by "can send"
  Future<List<CountryWithMethods>> getSendingCountries() async {
    final allCountries = await getCountriesWithMethods();
    return allCountries.where((c) => c.canSend).toList();
  }
}
