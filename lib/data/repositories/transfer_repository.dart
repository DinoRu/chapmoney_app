// import 'package:dio/dio.dart';
// import 'package:flutter/foundation.dart';

// import '../../core/api/api_client.dart';
// import '../../core/api/api_exceptions.dart';
// import '../models/finance_models.dart';

// class TransferRepository {
//   final ApiClient _apiClient;

//   TransferRepository({required ApiClient apiClient}) : _apiClient = apiClient;

//   // ============================================
//   // Helpers
//   // ============================================

//   Future<T> _guard<T>(
//     String operationLabel,
//     Future<T> Function() action,
//   ) async {
//     try {
//       return await action();
//     } on ApiException {
//       // ✅ Si déjà une ApiException, ne pas la rewrap
//       rethrow;
//     } on DioException catch (e) {
//       _logDio(operationLabel, e);
//       throw ApiException.fromDioError(e);
//     } catch (e, st) {
//       debugPrint('❌ [$operationLabel] Unexpected error: $e');
//       debugPrintStack(stackTrace: st);
//       throw const ApiException(
//         message: 'Erreur inattendue',
//         type: ApiErrorType.unknown,
//         isRetryable: false,
//       );
//     }
//   }

//   void _logDio(String label, DioException e) {
//     final status = e.response?.statusCode;
//     debugPrint('❌ [$label] DioException type=${e.type} status=$status');
//     if (e.response?.data != null) {
//       debugPrint('❌ [$label] response.data=${e.response?.data}');
//     } else {
//       debugPrint('❌ [$label] message=${e.message}');
//     }
//   }

//   // ============================================
//   // API Calls
//   // ============================================

//   /// POST /transfers/quote
//   Future<TransferQuote> calculateQuote({
//     required String fromCountryId,
//     required String toCountryId,
//     required double amount,
//     required bool includeFee,
//   }) {
//     return _guard<TransferQuote>('POST /transfers/quote', () async {
//       debugPrint(
//         '📤 POST /transfers/quote from=$fromCountryId to=$toCountryId amount=$amount includeFee=$includeFee',
//       );

//       final response = await _apiClient.post(
//         '/transfers/quote',
//         data: {
//           'from_country_id': fromCountryId,
//           'to_country_id': toCountryId,
//           'amount': amount,
//           'include_fee': includeFee,
//         },
//       );

//       return TransferQuote.fromJson(response.data as Map<String, dynamic>);
//     });
//   }

//   /// GET /transfers/methods?from_country_id=...&to_country_id=...
//   Future<TransferMethodsResponse> getTransferMethods({
//     required String fromCountryId,
//     required String toCountryId,
//   }) {
//     return _guard<TransferMethodsResponse>('GET /transfers/methods', () async {
//       debugPrint(
//         '📤 GET /transfers/methods from=$fromCountryId to=$toCountryId',
//       );

//       final response = await _apiClient.get(
//         '/transfers/methods',
//         queryParameters: {
//           'from_country_id': fromCountryId,
//           'to_country_id': toCountryId,
//         },
//       );

//       return TransferMethodsResponse.fromJson(
//         response.data as Map<String, dynamic>,
//       );
//     });
//   }

//   /// POST /transfers/preview
//   Future<TransferQuote> previewTransfer({
//     required String fromCountryId,
//     required String toCountryId,
//     required String paymentMethodId,
//     required String receivingMethodId,
//     required double amount,
//     required bool includeFee,
//     required String recipientName,
//     required String recipientPhone,
//   }) {
//     return _guard<TransferQuote>('POST /transfers/preview', () async {
//       debugPrint('📤 POST /transfers/preview');

//       final response = await _apiClient.post(
//         '/transfers/preview',
//         data: {
//           'from_country_id': fromCountryId,
//           'to_country_id': toCountryId,
//           'payment_method_id': paymentMethodId,
//           'receiving_method_id': receivingMethodId,
//           'amount': amount,
//           'include_fee': includeFee,
//           'recipient_name': recipientName,
//           'recipient_phone': recipientPhone,
//         },
//       );

//       return TransferQuote.fromJson(response.data as Map<String, dynamic>);
//     });
//   }

//   /// POST /transactions (si ton backend crée le transfert via transactions)
//   Future<Transfer> createTransfer({
//     required String fromCountryId,
//     required String toCountryId,
//     required String paymentMethodId,
//     required String receivingMethodId,
//     required double amount,
//     required bool includeFee,
//     required String recipientFirstName,
//     required String recipientLastName,
//     required String recipientPhone,
//   }) {
//     return _guard<Transfer>('POST /transactions', () async {
//       debugPrint('📤 POST /transactions (create transfer)');

//       final response = await _apiClient.post(
//         '/transactions',
//         data: {
//           'from_country_id': fromCountryId,
//           'to_country_id': toCountryId,
//           'payment_method_id': paymentMethodId,
//           'receiving_method_id': receivingMethodId,
//           'amount': amount,
//           'include_fee': includeFee,
//           'recipient_first_name': recipientFirstName,
//           'recipient_last_name': recipientLastName,
//           'recipient_phone': recipientPhone,
//         },
//       );

//       return Transfer.fromJson(response.data as Map<String, dynamic>);
//     });
//   }

//   /// GET /transfer/history
//   Future<List<Transfer>> getTransferHistory({
//     int limit = 20,
//     int offset = 0,
//     String? status,
//   }) {
//     return _guard<List<Transfer>>('GET /transfer/history', () async {
//       debugPrint('📤 GET /transfer/history');

//       final response = await _apiClient.get(
//         '/transfer/history',
//         queryParameters: {
//           'limit': limit,
//           'offset': offset,
//           if (status != null) 'status': status,
//         },
//       );

//       final data = response.data as List<dynamic>;
//       return data
//           .map((json) => Transfer.fromJson(json as Map<String, dynamic>))
//           .toList();
//     });
//   }
// }
