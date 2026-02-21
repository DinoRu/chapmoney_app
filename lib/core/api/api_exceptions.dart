import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_exceptions.freezed.dart';

enum ApiErrorType {
  network,
  timeout,
  cancelled,
  validation,
  unauthorized,
  forbidden,
  notFound,
  conflict,
  rateLimited,
  server,
  unknown,
}

@freezed
class ApiException with _$ApiException implements Exception {
  const factory ApiException({
    required String message,
    required ApiErrorType type,
    int? statusCode,
    String? detail,
    Map<String, dynamic>? data,
    @Default(false) bool isRetryable,
  }) = _ApiException;

  /// ✅ Validation (field errors)
  const factory ApiException.validation({
    required String message,
    @Default(ApiErrorType.validation) ApiErrorType type,
    int? statusCode,
    String? detail,
    Map<String, dynamic>? data,
    @Default(false) bool isRetryable,
    Map<String, List<String>>? fieldErrors,
  }) = _ValidationApiException;

  const factory ApiException.unauthorized({
    @Default('Session expirée. Veuillez vous reconnecter.') String message,
    @Default(ApiErrorType.unauthorized) ApiErrorType type,
    @Default(401) int statusCode,
    String? detail,
    Map<String, dynamic>? data,
    @Default(false) bool isRetryable,
  }) = _UnauthorizedApiException;

  const factory ApiException.forbidden({
    @Default('Accès refusé.') String message,
    @Default(ApiErrorType.forbidden) ApiErrorType type,
    @Default(403) int statusCode,
    String? detail,
    Map<String, dynamic>? data,
    @Default(false) bool isRetryable,
  }) = _ForbiddenApiException;

  const factory ApiException.notFound({
    @Default('Ressource non trouvée.') String message,
    @Default(ApiErrorType.notFound) ApiErrorType type,
    @Default(404) int statusCode,
    String? detail,
    Map<String, dynamic>? data,
    @Default(false) bool isRetryable,
  }) = _NotFoundApiException;

  const factory ApiException.network({
    @Default('Pas de connexion internet') String message,
    @Default(ApiErrorType.network) ApiErrorType type,
    int? statusCode,
    String? detail,
    Map<String, dynamic>? data,
    @Default(true) bool isRetryable,
  }) = _NetworkApiException;

  const factory ApiException.timeout({
    @Default('Connexion expirée') String message,
    @Default(ApiErrorType.timeout) ApiErrorType type,
    int? statusCode,
    String? detail,
    Map<String, dynamic>? data,
    @Default(true) bool isRetryable,
  }) = _TimeoutApiException;

  const factory ApiException.server({
    @Default('Erreur du serveur') String message,
    @Default(ApiErrorType.server) ApiErrorType type,
    int? statusCode,
    String? detail,
    Map<String, dynamic>? data,
    @Default(true) bool isRetryable,
  }) = _ServerApiException;

  const factory ApiException.rateLimited({
    @Default('Trop de requêtes. Veuillez réessayer plus tard.') String message,
    @Default(ApiErrorType.rateLimited) ApiErrorType type,
    @Default(429) int statusCode,
    String? detail,
    Map<String, dynamic>? data,
    @Default(true) bool isRetryable,
  }) = _RateLimitedApiException;

  const ApiException._();

  // ============================================================
  // ✅ MAIN FACTORY: DioException -> ApiException
  // ============================================================
  factory ApiException.fromDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ApiException.timeout();

      case DioExceptionType.cancel:
        return const ApiException(
          message: 'Requête annulée',
          type: ApiErrorType.cancelled,
          isRetryable: false,
        );

      case DioExceptionType.connectionError:
        return const ApiException.network();

      case DioExceptionType.badCertificate:
        return const ApiException(
          message: 'Certificat SSL invalide',
          type: ApiErrorType.unknown,
          isRetryable: false,
        );

      case DioExceptionType.badResponse:
        return _handleBadResponse(error);

      case DioExceptionType.unknown:
        // ex: SocketException, etc.
        return ApiException(
          message: error.message ?? 'Une erreur est survenue',
          type: ApiErrorType.unknown,
          isRetryable: true,
        );
    }
  }

  // ============================================================
  // ✅ BAD RESPONSE PARSING (FastAPI / Custom JSON)
  // ============================================================
  static ApiException _handleBadResponse(DioException error) {
    final statusCode = error.response?.statusCode;
    final raw = error.response?.data;

    final parsed = _parseBackendError(raw);

    final type = _getErrorTypeFromStatusCode(statusCode);
    final retryable = _isRetryableError(statusCode);

    // Routes spécifiques
    if (type == ApiErrorType.unauthorized) {
      return const ApiException.unauthorized();
    }
    if (type == ApiErrorType.forbidden) {
      return const ApiException.forbidden();
    }
    if (type == ApiErrorType.notFound) {
      return const ApiException.notFound();
    }
    if (type == ApiErrorType.rateLimited) {
      return const ApiException.rateLimited();
    }

    // ✅ Validation : si on a fieldErrors OU code 400/422
    final isValidation =
        type == ApiErrorType.validation ||
        statusCode == 422 ||
        (parsed.fieldErrors != null && parsed.fieldErrors!.isNotEmpty);

    if (isValidation) {
      return ApiException.validation(
        message: parsed.message ?? 'Données invalides',
        statusCode: statusCode,
        detail: parsed.detail,
        data: parsed.data,
        isRetryable: false,
        fieldErrors: parsed.fieldErrors,
      );
    }

    // ✅ Server errors
    if (type == ApiErrorType.server) {
      return ApiException.server(
        message: parsed.message ?? 'Erreur du serveur',
        statusCode: statusCode,
        detail: parsed.detail,
        data: parsed.data,
        isRetryable: retryable,
      );
    }

    // Default
    return ApiException(
      message: parsed.message ?? 'Une erreur est survenue',
      type: type,
      statusCode: statusCode,
      detail: parsed.detail,
      data: parsed.data,
      isRetryable: retryable,
    );
  }

  // ============================================================
  // ✅ Parsing helper: FastAPI
  // ============================================================
  static _ParsedError _parseBackendError(dynamic raw) {
    // On garde les données si possible
    Map<String, dynamic>? asMap;
    if (raw is Map<String, dynamic>) {
      asMap = raw;
    }

    // 1) Cas FastAPI: {"detail": "xxx"}
    if (asMap != null && asMap['detail'] is String) {
      final msg = (asMap['detail'] as String).trim();
      return _ParsedError(
        message: msg.isEmpty ? 'Une erreur est survenue' : msg,
        detail: msg,
        data: asMap,
      );
    }

    // 2) Cas FastAPI validation: {"detail": [ {loc, msg, type}, ... ]}
    if (asMap != null && asMap['detail'] is List) {
      final detailList = asMap['detail'] as List;
      final fieldErrors = _extractFieldErrorsFromFastApiDetail(detailList);

      // message global -> on prend le premier msg si dispo
      String? firstMsg;
      for (final item in detailList) {
        if (item is Map<String, dynamic> && item['msg'] is String) {
          firstMsg = (item['msg'] as String).trim();
          if (firstMsg.isNotEmpty) break;
        }
      }

      return _ParsedError(
        message: firstMsg ?? 'Données invalides',
        detail: 'Validation error',
        data: asMap,
        fieldErrors: fieldErrors.isEmpty ? null : fieldErrors,
      );
    }

    // 3) Format custom: {"message": "...", "errors": {...}}
    if (asMap != null && asMap['message'] is String) {
      final msg = (asMap['message'] as String).trim();
      Map<String, List<String>>? fieldErrors;

      if (asMap['errors'] is Map<String, dynamic>) {
        fieldErrors = _extractFieldErrorsFromCustom(asMap['errors']);
      }

      return _ParsedError(
        message: msg.isEmpty ? 'Une erreur est survenue' : msg,
        detail: asMap['detail']?.toString(),
        data: asMap,
        fieldErrors: fieldErrors,
      );
    }

    // 4) Si c'est une string brute
    if (raw is String) {
      final msg = raw.trim();
      return _ParsedError(
        message: msg.isEmpty ? 'Une erreur est survenue' : msg,
        detail: msg,
        data: asMap,
      );
    }

    // 5) fallback
    return _ParsedError(
      message: 'Une erreur est survenue',
      detail: null,
      data: asMap,
    );
  }

  static Map<String, List<String>> _extractFieldErrorsFromFastApiDetail(
    List detailList,
  ) {
    // FastAPI detail item:
    // { "loc": ["body", "field"], "msg": "...", "type": "..." }
    final errors = <String, List<String>>{};

    for (final item in detailList) {
      if (item is! Map) continue;

      final loc = item['loc'];
      final msg = item['msg'];

      if (msg == null) continue;
      final message = msg.toString().trim();
      if (message.isEmpty) continue;

      String key = 'unknown';
      if (loc is List && loc.isNotEmpty) {
        // Ex: ["body", "send_amount"] -> send_amount
        // Ex: ["query", "page"] -> page
        // Ex: ["body", "user", "email"] -> user.email
        final parts = loc.map((e) => e.toString()).toList();
        // On enlève "body"/"query"/"path"/"header" si présent
        final cleaned = parts.where(
          (p) => p != 'body' && p != 'query' && p != 'path' && p != 'header',
        );
        key = cleaned.isEmpty ? parts.last : cleaned.join('.');
      }

      errors.putIfAbsent(key, () => <String>[]).add(message);
    }

    return errors;
  }

  static Map<String, List<String>>? _extractFieldErrorsFromCustom(
    dynamic errorsRaw,
  ) {
    // Attendu: {"field": ["err1", "err2"], "other": "err"}
    if (errorsRaw is! Map<String, dynamic>) return null;

    final result = <String, List<String>>{};
    for (final entry in errorsRaw.entries) {
      final k = entry.key;
      final v = entry.value;

      if (v is List) {
        result[k] = v.map((e) => e.toString()).toList();
      } else if (v != null) {
        result[k] = [v.toString()];
      }
    }
    return result.isEmpty ? null : result;
  }

  // ============================================================
  // Status code mapping
  // ============================================================
  static ApiErrorType _getErrorTypeFromStatusCode(int? statusCode) {
    if (statusCode == null) return ApiErrorType.unknown;

    if (statusCode == 401) return ApiErrorType.unauthorized;
    if (statusCode == 403) return ApiErrorType.forbidden;
    if (statusCode == 404) return ApiErrorType.notFound;
    if (statusCode == 409) return ApiErrorType.conflict;
    if (statusCode == 429) return ApiErrorType.rateLimited;

    // FastAPI validation = 422, mais parfois 400 aussi
    if (statusCode == 400 || statusCode == 422) return ApiErrorType.validation;

    if (statusCode >= 500) return ApiErrorType.server;

    if (statusCode >= 400 && statusCode < 500) return ApiErrorType.validation;

    return ApiErrorType.unknown;
  }

  static bool _isRetryableError(int? statusCode) {
    if (statusCode == null) return false;
    const retryableCodes = [408, 429, 500, 502, 503, 504];
    return retryableCodes.contains(statusCode);
  }

  // ============================================================
  // UI-friendly message
  // ============================================================
  String get userMessage => when(
    (message, type, statusCode, detail, data, isRetryable) {
      switch (type) {
        case ApiErrorType.network:
          return 'Pas de connexion internet. Vérifiez votre connexion.';
        case ApiErrorType.timeout:
          return 'La connexion a pris trop de temps. Réessayez.';
        case ApiErrorType.cancelled:
          return 'Requête annulée';
        case ApiErrorType.validation:
          return message;
        case ApiErrorType.unauthorized:
          return 'Session expirée. Veuillez vous reconnecter.';
        case ApiErrorType.forbidden:
          return 'Accès refusé.';
        case ApiErrorType.notFound:
          return 'Ressource non trouvée.';
        case ApiErrorType.conflict:
          return message;
        case ApiErrorType.rateLimited:
          return 'Trop de requêtes. Réessayez dans un moment.';
        case ApiErrorType.server:
          return 'Erreur du serveur. Réessayez plus tard.';
        case ApiErrorType.unknown:
          return 'Une erreur inattendue est survenue.';
      }
    },
    validation:
        (message, type, statusCode, detail, data, isRetryable, fieldErrors) {
          // Si on veut afficher une erreur plus précise
          // (sinon return message direct)
          return message;
        },
    unauthorized: (message, type, statusCode, detail, data, isRetryable) =>
        message,
    forbidden: (message, type, statusCode, detail, data, isRetryable) =>
        message,
    notFound: (message, type, statusCode, detail, data, isRetryable) => message,
    network: (message, type, statusCode, detail, data, isRetryable) => message,
    timeout: (message, type, statusCode, detail, data, isRetryable) => message,
    server: (message, type, statusCode, detail, data, isRetryable) => message,
    rateLimited: (message, type, statusCode, detail, data, isRetryable) =>
        message,
  );

  @override
  String toString() => message;
}

// ============================================================
// Internal parsed error struct
// ============================================================
class _ParsedError {
  final String? message;
  final String? detail;
  final Map<String, dynamic>? data;
  final Map<String, List<String>>? fieldErrors;

  _ParsedError({this.message, this.detail, this.data, this.fieldErrors});
}
