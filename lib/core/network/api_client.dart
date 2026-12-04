import 'dart:async';

import 'package:dio/dio.dart';

import '../services/token_store.dart';
import 'api_config.dart';
import 'api_exception.dart';
import 'api_response.dart';

class ApiClient {
  ApiClient({
    Dio? dio,
    TokenStore? tokenStore,
    String? baseUrl,
    this.allowMockData = false,
  }) : baseUrl = _normalizeBaseUrl(baseUrl ?? ApiConfig.baseUrl),
       _tokenStore = tokenStore ?? SecureTokenStore(),
       dio = dio ?? Dio() {
    this.dio.options.baseUrl = this.baseUrl;
    this.dio.options.connectTimeout = ApiConfig.connectTimeout;
    this.dio.options.receiveTimeout = ApiConfig.receiveTimeout;
    this.dio.options.sendTimeout = ApiConfig.sendTimeout;
    this.dio.options.headers['Accept'] = 'application/json';
    this.dio.options.headers['ngrok-skip-browser-warning'] = 'true';
    this.dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: _attachToken,
        onError: _handleUnauthorized,
      ),
    );
  }

  static const String skipAuthenticationExtra = 'skipAuthentication';
  static const String skipRefreshExtra = 'skipRefresh';
  static const String retriedAfterRefreshExtra = 'retriedAfterRefresh';

  final String baseUrl;
  final bool allowMockData;
  final TokenStore _tokenStore;
  final Dio dio;

  Future<String?>? _refreshInFlight;
  void Function()? onSessionExpired;

  bool get isConfigured => baseUrl.isNotEmpty;

  Future<ApiResponse<dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) {
    return _request(
      'GET',
      path,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  Future<ApiResponse<dynamic>> post(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
  }) {
    return _request(
      'POST',
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
    );
  }

  Future<ApiResponse<dynamic>> patch(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) {
    return _request(
      'PATCH',
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  Future<ApiResponse<dynamic>> put(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
  }) {
    return _request(
      'PUT',
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
    );
  }

  Future<ApiResponse<dynamic>> delete(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) {
    return _request(
      'DELETE',
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) {
    return _tokenStore.saveTokens(
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
  }

  Future<void> clearTokens() => _tokenStore.clear();

  Future<ApiResponse<dynamic>> _request(
    String method,
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
  }) async {
    if (!isConfigured) {
      throw const ApiException(
        message: 'API_BASE_URL is not configured.',
        code: 'API_NOT_CONFIGURED',
      );
    }

    try {
      final response = await dio.request<dynamic>(
        path.startsWith('/') ? path.substring(1) : path,
        data: data,
        queryParameters: queryParameters,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        options: (options ?? Options()).copyWith(method: method),
      );
      final body = response.data;
      if (body is! Map<String, dynamic>) {
        throw const ApiException(
          message: 'The server returned an unexpected response.',
          code: 'INVALID_RESPONSE',
        );
      }
      return ApiResponse<dynamic>.fromJson(body);
    } on ApiException {
      rethrow;
    } on DioException catch (exception) {
      throw ApiException.fromDio(exception);
    }
  }

  Future<void> _attachToken(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    options.headers['Accept'] = 'application/json';
    options.headers['ngrok-skip-browser-warning'] = 'true';
    if (options.extra[skipAuthenticationExtra] == true) {
      handler.next(options);
      return;
    }

    try {
      final token = await _tokenStore.readAccessToken();
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
      handler.next(options);
    } catch (error) {
      handler.reject(
        DioException(
          requestOptions: options,
          error: ApiException(
            message: 'Unable to read secure authentication data.',
            code: 'TOKEN_STORAGE_ERROR',
          ),
        ),
      );
    }
  }

  Future<void> _handleUnauthorized(
    DioException exception,
    ErrorInterceptorHandler handler,
  ) async {
    final options = exception.requestOptions;
    if (exception.response?.statusCode != 401 ||
        options.extra[skipRefreshExtra] == true ||
        options.extra[retriedAfterRefreshExtra] == true ||
        options.extra[skipAuthenticationExtra] == true) {
      handler.next(exception);
      return;
    }

    try {
      final accessToken = await _refreshToken();
      if (accessToken == null) {
        await _expireSession();
        handler.next(exception);
        return;
      }

      final headers = Map<String, dynamic>.from(options.headers)
        ..['Authorization'] = 'Bearer $accessToken';
      final retryOptions = options.copyWith(
        headers: headers,
        extra: {...options.extra, retriedAfterRefreshExtra: true},
      );
      final response = await dio.fetch<dynamic>(retryOptions);
      handler.resolve(response);
    } catch (refreshError) {
      await _expireSession();
      handler.reject(
        refreshError is DioException
            ? refreshError
            : DioException(
                requestOptions: options,
                error: refreshError,
                type: DioExceptionType.badResponse,
              ),
      );
    }
  }

  Future<String?> _refreshToken() {
    final inFlight = _refreshInFlight;
    if (inFlight != null) return inFlight;

    final refreshFuture = _performRefresh();
    _refreshInFlight = refreshFuture;
    return refreshFuture.whenComplete(() {
      if (identical(_refreshInFlight, refreshFuture)) {
        _refreshInFlight = null;
      }
    });
  }

  Future<String?> _performRefresh() async {
    final refreshToken = await _tokenStore.readRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) return null;

    final response = await dio.post<dynamic>(
      'auth/refresh',
      data: {'refreshToken': refreshToken},
      options: Options(
        extra: {skipAuthenticationExtra: true, skipRefreshExtra: true},
      ),
    );
    final body = response.data;
    if (body is! Map<String, dynamic>) {
      throw const ApiException(
        message: 'The token refresh response was invalid.',
        code: 'INVALID_REFRESH_RESPONSE',
      );
    }
    final envelope = ApiResponse<dynamic>.fromJson(body);
    final data = envelope.data;
    if (data is! Map<String, dynamic>) {
      throw const ApiException(
        message: 'The token refresh response was invalid.',
        code: 'INVALID_REFRESH_RESPONSE',
      );
    }
    final accessToken = data['accessToken'];
    final nextRefreshToken = data['refreshToken'];
    if (accessToken is! String || accessToken.isEmpty) {
      throw const ApiException(
        message: 'The token refresh response did not include an access token.',
        code: 'INVALID_REFRESH_RESPONSE',
      );
    }

    await _tokenStore.saveTokens(
      accessToken: accessToken,
      refreshToken: nextRefreshToken is String && nextRefreshToken.isNotEmpty
          ? nextRefreshToken
          : refreshToken,
    );
    return accessToken;
  }

  Future<void> _expireSession() async {
    await _tokenStore.clear();
    onSessionExpired?.call();
  }

  static String _normalizeBaseUrl(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty || trimmed.endsWith('/')) return trimmed;
    return '$trimmed/';
  }
}
