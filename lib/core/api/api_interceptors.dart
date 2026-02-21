import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'api_config.dart';
import 'api_exceptions.dart';

// ========== AUTH INTERCEPTOR ==========

/// Intercepteur pour ajouter le token d'authentification
class AuthInterceptor extends Interceptor {
  final Future<String?> Function() getAccessToken;

  AuthInterceptor({required this.getAccessToken});

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Récupérer le token
    final token = await getAccessToken();

    // Ajouter le token aux headers si disponible
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    return handler.next(options);
  }
}

// ========== LOGGING INTERCEPTOR ==========

/// Intercepteur pour logger les requêtes et réponses
class LoggingInterceptor extends Interceptor {
  final bool verbose;

  LoggingInterceptor({this.verbose = false});

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (ApiConfig.enableLogging) {
      debugPrint('┌────── REQUEST ──────');
      debugPrint('│ ${options.method} ${options.uri}');

      if (verbose && ApiConfig.enableVerboseLogging) {
        debugPrint('│ Headers: ${options.headers}');
        if (options.data != null) {
          debugPrint('│ Body: ${options.data}');
        }
        if (options.queryParameters.isNotEmpty) {
          debugPrint('│ Query: ${options.queryParameters}');
        }
      }

      debugPrint('└─────────────────────');
    }

    return handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (ApiConfig.enableLogging) {
      debugPrint('┌────── RESPONSE ──────');
      debugPrint('│ ${response.statusCode} ${response.requestOptions.uri}');

      if (verbose && ApiConfig.enableVerboseLogging) {
        debugPrint('│ Headers: ${response.headers}');
        debugPrint('│ Body: ${response.data}');
      }

      debugPrint('└──────────────────────');
    }

    return handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (ApiConfig.enableLogging) {
      debugPrint('┌────── ERROR ──────');
      debugPrint('│ ${err.requestOptions.method} ${err.requestOptions.uri}');
      debugPrint('│ ${err.type}');
      debugPrint('│ ${err.message}');

      if (verbose && err.response != null) {
        debugPrint('│ Status: ${err.response?.statusCode}');
        debugPrint('│ Data: ${err.response?.data}');
      }

      debugPrint('└───────────────────');
    }

    return handler.next(err);
  }
}

// ========== RETRY INTERCEPTOR ==========

/// Intercepteur pour réessayer automatiquement les requêtes échouées
class RetryInterceptor extends Interceptor {
  final Dio dio;
  final int maxRetries;
  final Duration initialDelay;
  final List<int> retryStatusCodes;

  RetryInterceptor({
    required this.dio,
    this.maxRetries = ApiConfig.maxRetries,
    this.initialDelay = ApiConfig.initialRetryDelay,
    this.retryStatusCodes = ApiConfig.retryStatusCodes,
  });

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    // Vérifier si on peut réessayer
    if (!_shouldRetry(err)) {
      return handler.next(err);
    }

    // Récupérer le nombre de tentatives depuis les extra
    final retriesLeft =
        err.requestOptions.extra['retries_left'] as int? ?? maxRetries;

    if (retriesLeft <= 0) {
      debugPrint('🔄 Max retries reached for ${err.requestOptions.uri}');
      return handler.next(err);
    }

    // Calculer le délai avec backoff exponentiel
    final delay = _calculateDelay(maxRetries - retriesLeft);

    debugPrint(
      '🔄 Retry ${maxRetries - retriesLeft + 1}/$maxRetries '
      'after ${delay.inSeconds}s for ${err.requestOptions.uri}',
    );

    // Attendre avant de réessayer
    await Future.delayed(delay);

    // Mettre à jour le nombre de tentatives restantes
    err.requestOptions.extra['retries_left'] = retriesLeft - 1;

    // Réessayer la requête
    try {
      final response = await dio.fetch(err.requestOptions);
      return handler.resolve(response);
    } on DioException catch (e) {
      return handler.next(e);
    }
  }

  /// Vérifier si la requête peut être réessayée
  bool _shouldRetry(DioException err) {
    // Ne pas réessayer les requêtes annulées
    if (err.type == DioExceptionType.cancel) {
      return false;
    }

    // Réessayer les timeouts
    if (err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.sendTimeout ||
        err.type == DioExceptionType.receiveTimeout) {
      return true;
    }

    // Réessayer les erreurs de connexion
    if (err.type == DioExceptionType.connectionError) {
      return true;
    }

    // Réessayer certains codes de statut HTTP
    final statusCode = err.response?.statusCode;
    if (statusCode != null && retryStatusCodes.contains(statusCode)) {
      return true;
    }

    return false;
  }

  /// Calculer le délai avec backoff exponentiel
  Duration _calculateDelay(int attemptNumber) {
    // Backoff exponentiel: delay * 2^attemptNumber
    final seconds = initialDelay.inSeconds * (1 << attemptNumber);
    // Maximum 30 secondes
    return Duration(seconds: seconds.clamp(1, 30));
  }
}

// ========== REFRESH TOKEN INTERCEPTOR ==========

/// Intercepteur pour rafraîchir automatiquement le token
class RefreshTokenInterceptor extends Interceptor {
  final Dio dio;
  final Future<String> Function() refreshToken;
  final Future<void> Function() onRefreshFailed;

  /// Verrou pour éviter les appels simultanés de refresh
  Completer<void>? _refreshCompleter;

  RefreshTokenInterceptor({
    required this.dio,
    required this.refreshToken,
    required this.onRefreshFailed,
  });

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    // Vérifier si c'est une erreur 401
    if (err.response?.statusCode != 401) {
      return handler.next(err);
    }

    // Ne pas rafraîchir si c'est déjà l'endpoint de refresh token
    if (err.requestOptions.path.contains(ApiConfig.authRefreshToken)) {
      await onRefreshFailed();
      return handler.next(err);
    }

    debugPrint('🔄 Token expired, refreshing...');

    try {
      // Attendre si un refresh est déjà en cours
      if (_refreshCompleter != null) {
        await _refreshCompleter!.future;
      } else {
        // Créer un nouveau completer
        _refreshCompleter = Completer<void>();

        try {
          // Rafraîchir le token
          await refreshToken();
          debugPrint('✅ Token refreshed successfully');

          // Compléter le refresh
          _refreshCompleter!.complete();
        } catch (e) {
          debugPrint('❌ Token refresh failed: $e');
          _refreshCompleter!.completeError(e);
          await onRefreshFailed();
          return handler.next(err);
        } finally {
          _refreshCompleter = null;
        }
      }

      // Réessayer la requête avec le nouveau token
      final response = await dio.fetch(err.requestOptions);
      return handler.resolve(response);
    } catch (e) {
      return handler.next(err);
    }
  }
}

// ========== ERROR HANDLER INTERCEPTOR ==========

/// Intercepteur pour convertir les erreurs Dio en ApiException
class ErrorHandlerInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Convertir en ApiException
    final apiException = ApiException.fromDioError(err);

    // Créer une nouvelle DioException avec l'ApiException
    final modifiedError = DioException(
      requestOptions: err.requestOptions,
      response: err.response,
      type: err.type,
      error: apiException,
      message: apiException.message,
    );

    return handler.next(modifiedError);
  }
}

// ========== CONNECTIVITY INTERCEPTOR ==========

/// Intercepteur pour vérifier la connectivité avant la requête
class ConnectivityInterceptor extends Interceptor {
  final Future<bool> Function() checkConnectivity;

  ConnectivityInterceptor({required this.checkConnectivity});

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Vérifier la connectivité
    final hasConnection = await checkConnectivity();

    if (!hasConnection) {
      // Pas de connexion, rejeter la requête
      return handler.reject(
        DioException(
          requestOptions: options,
          type: DioExceptionType.connectionError,
          error: const ApiException.network(),
          message: 'Pas de connexion internet',
        ),
        true,
      );
    }

    return handler.next(options);
  }
}

// ========== CACHE INTERCEPTOR (Simple) ==========

/// Intercepteur pour le cache simple
class CacheInterceptor extends Interceptor {
  final Map<String, _CacheEntry> _cache = {};
  final Duration cacheDuration;

  CacheInterceptor({this.cacheDuration = ApiConfig.defaultCacheDuration});

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Seulement pour les GET
    if (options.method.toUpperCase() != 'GET') {
      return handler.next(options);
    }

    // Vérifier si on doit utiliser le cache
    final useCache = options.extra['use_cache'] as bool? ?? false;
    if (!useCache) {
      return handler.next(options);
    }

    // Générer la clé de cache
    final cacheKey = _generateCacheKey(options);
    final cachedEntry = _cache[cacheKey];

    // Vérifier si le cache est valide
    if (cachedEntry != null && !cachedEntry.isExpired) {
      debugPrint('📦 Using cached response for ${options.uri}');
      return handler.resolve(cachedEntry.response);
    }

    return handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // Seulement pour les GET avec succès
    if (response.requestOptions.method.toUpperCase() == 'GET' &&
        response.statusCode == 200) {
      final useCache =
          response.requestOptions.extra['use_cache'] as bool? ?? false;

      if (useCache) {
        final cacheKey = _generateCacheKey(response.requestOptions);
        _cache[cacheKey] = _CacheEntry(
          response: response,
          expiresAt: DateTime.now().add(cacheDuration),
        );
        debugPrint('💾 Cached response for ${response.requestOptions.uri}');
      }
    }

    return handler.next(response);
  }

  /// Générer une clé de cache
  String _generateCacheKey(RequestOptions options) {
    return '${options.method}_${options.uri}_${options.queryParameters}';
  }

  /// Nettoyer le cache
  void clearCache() {
    _cache.clear();
    debugPrint('🗑️ Cache cleared');
  }
}

/// Entrée de cache
class _CacheEntry {
  final Response response;
  final DateTime expiresAt;

  _CacheEntry({required this.response, required this.expiresAt});

  bool get isExpired => DateTime.now().isAfter(expiresAt);
}
