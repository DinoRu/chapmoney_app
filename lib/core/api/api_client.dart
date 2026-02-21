import 'package:dio/dio.dart';
import 'api_config.dart';
import 'api_interceptors.dart';
import 'api_exceptions.dart';

/// Client API centralisé avec intercepteurs avancés
class ApiClient {
  late final Dio _dio;
  final CacheInterceptor? _cacheInterceptor;

  ApiClient({
    required Future<String?> Function() getAccessToken,
    required Future<String> Function() refreshToken,
    required Future<void> Function() onRefreshFailed,
    Future<bool> Function()? checkConnectivity,
    bool enableCache = false,
    bool enableVerboseLogging = false,
  }) : _cacheInterceptor = enableCache ? CacheInterceptor() : null {
    _dio = Dio(_buildBaseOptions());
    _setupInterceptors(
      getAccessToken: getAccessToken,
      refreshToken: refreshToken,
      onRefreshFailed: onRefreshFailed,
      checkConnectivity: checkConnectivity,
      enableVerboseLogging: enableVerboseLogging,
    );
  }

  /// Configuration de base de Dio
  BaseOptions _buildBaseOptions() {
    return BaseOptions(
      baseUrl: ApiConfig.baseUrl,
      connectTimeout: ApiConfig.connectTimeout,
      receiveTimeout: ApiConfig.receiveTimeout,
      sendTimeout: ApiConfig.sendTimeout,
      headers: ApiConfig.defaultHeaders,
      validateStatus: (status) {
        // Accepter tous les codes de statut pour les gérer dans les intercepteurs
        return status != null && status < 500;
      },
    );
  }

  /// Configuration des intercepteurs
  void _setupInterceptors({
    required Future<String?> Function() getAccessToken,
    required Future<String> Function() refreshToken,
    required Future<void> Function() onRefreshFailed,
    Future<bool> Function()? checkConnectivity,
    required bool enableVerboseLogging,
  }) {
    _dio.interceptors.clear();

    // 1. Connectivité (optionnel - premier pour éviter les requêtes inutiles)
    if (checkConnectivity != null) {
      _dio.interceptors.add(
        ConnectivityInterceptor(checkConnectivity: checkConnectivity),
      );
    }

    // 2. Cache (avant auth pour servir du cache sans token)
    if (_cacheInterceptor != null) {
      _dio.interceptors.add(_cacheInterceptor);
    }

    // 3. Auth (ajouter le token)
    _dio.interceptors.add(AuthInterceptor(getAccessToken: getAccessToken));

    // 4. Logging (pour voir les requêtes avec le token)
    _dio.interceptors.add(LoggingInterceptor(verbose: enableVerboseLogging));

    // 5. Refresh Token (gérer l'expiration du token)
    _dio.interceptors.add(
      RefreshTokenInterceptor(
        dio: _dio,
        refreshToken: refreshToken,
        onRefreshFailed: onRefreshFailed,
      ),
    );

    // 6. Retry (réessayer les requêtes échouées)
    _dio.interceptors.add(RetryInterceptor(dio: _dio));

    // 7. Error Handler (dernier pour formater les erreurs)
    _dio.interceptors.add(ErrorHandlerInterceptor());
  }

  // ========== MÉTHODES HTTP ==========

  /// GET request
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    bool useCache = false,
  }) async {
    try {
      final response = await _dio.get<T>(
        path,
        queryParameters: queryParameters,
        options: _mergeOptions(options, useCache: useCache),
        cancelToken: cancelToken,
      );
      return response;
    } on DioException catch (e) {
      throw _extractApiException(e);
    }
  }

  /// POST request
  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.post<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return response;
    } on DioException catch (e) {
      throw _extractApiException(e);
    }
  }

  /// PUT request
  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.put<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return response;
    } on DioException catch (e) {
      throw _extractApiException(e);
    }
  }

  /// PATCH request
  Future<Response<T>> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.patch<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return response;
    } on DioException catch (e) {
      throw _extractApiException(e);
    }
  }

  /// DELETE request
  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.delete<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return response;
    } on DioException catch (e) {
      throw _extractApiException(e);
    }
  }

  // ========== MÉTHODES UTILITAIRES ==========

  /// Merger les options avec les paramètres par défaut
  Options? _mergeOptions(Options? options, {bool useCache = false}) {
    if (useCache) {
      final extra = options?.extra ?? {};
      extra['use_cache'] = true;
      return (options ?? Options()).copyWith(extra: extra);
    }
    return options;
  }

  /// Extraire l'ApiException de la DioException
  ApiException _extractApiException(DioException error) {
    if (error.error is ApiException) {
      return error.error as ApiException;
    }
    return ApiException.fromDioError(error);
  }

  /// Nettoyer le cache
  void clearCache() {
    _cacheInterceptor?.clearCache();
  }

  /// Accéder au Dio sous-jacent (si nécessaire)
  Dio get dio => _dio;
}

/// Builder pour créer un ApiClient avec configuration fluide
class ApiClientBuilder {
  Future<String?> Function()? _getAccessToken;
  Future<String> Function()? _refreshToken;
  Future<void> Function()? _onRefreshFailed;
  Future<bool> Function()? _checkConnectivity;
  bool _enableCache = false;
  bool _enableVerboseLogging = false;

  /// Définir la fonction pour obtenir le token d'accès
  ApiClientBuilder withAccessToken(Future<String?> Function() getAccessToken) {
    _getAccessToken = getAccessToken;
    return this;
  }

  /// Définir la fonction pour rafraîchir le token
  ApiClientBuilder withRefreshToken(Future<String> Function() refreshToken) {
    _refreshToken = refreshToken;
    return this;
  }

  /// Définir le callback en cas d'échec du refresh
  ApiClientBuilder onRefreshFailed(Future<void> Function() onRefreshFailed) {
    _onRefreshFailed = onRefreshFailed;
    return this;
  }

  /// Définir la fonction pour vérifier la connectivité
  ApiClientBuilder withConnectivityCheck(
    Future<bool> Function() checkConnectivity,
  ) {
    _checkConnectivity = checkConnectivity;
    return this;
  }

  /// Activer le cache
  ApiClientBuilder enableCache() {
    _enableCache = true;
    return this;
  }

  /// Activer les logs détaillés
  ApiClientBuilder enableVerboseLogging() {
    _enableVerboseLogging = true;
    return this;
  }

  /// Construire l'ApiClient
  ApiClient build() {
    if (_getAccessToken == null) {
      throw Exception('getAccessToken is required');
    }
    if (_refreshToken == null) {
      throw Exception('refreshToken is required');
    }
    if (_onRefreshFailed == null) {
      throw Exception('onRefreshFailed is required');
    }

    return ApiClient(
      getAccessToken: _getAccessToken!,
      refreshToken: _refreshToken!,
      onRefreshFailed: _onRefreshFailed!,
      checkConnectivity: _checkConnectivity,
      enableCache: _enableCache,
      enableVerboseLogging: _enableVerboseLogging,
    );
  }
}
