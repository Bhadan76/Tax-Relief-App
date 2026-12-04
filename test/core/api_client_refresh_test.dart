import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tax_app/core/network/api_client.dart';
import 'package:tax_app/core/services/token_store.dart';

void main() {
  test('concurrent unauthorized requests share one token refresh', () async {
    final dio = Dio();
    final adapter = _RefreshTestAdapter();
    dio.httpClientAdapter = adapter;
    final tokenStore = MemoryTokenStore();
    await tokenStore.saveTokens(
      accessToken: 'expired-access',
      refreshToken: 'refresh-token',
    );
    final apiClient = ApiClient(
      dio: dio,
      baseUrl: 'https://example.test/api/v1',
      tokenStore: tokenStore,
    );
    await Future.wait([
      apiClient.get('resource-a'),
      apiClient.get('resource-b'),
    ]);

    expect(adapter.refreshCount, 1);
    expect(await tokenStore.readAccessToken(), 'fresh-access');
    expect(await tokenStore.readRefreshToken(), 'fresh-refresh');
  });
}

class _RefreshTestAdapter implements HttpClientAdapter {
  int refreshCount = 0;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final path = options.uri.path;
    final authorization = options.headers['Authorization'];
    if (path.endsWith('/auth/refresh')) {
      refreshCount++;
      return _response(200, {
        'success': true,
        'message': 'Success',
        'data': {
          'accessToken': 'fresh-access',
          'refreshToken': 'fresh-refresh',
        },
        'meta': <String, dynamic>{},
      });
    }
    if (authorization == 'Bearer expired-access') {
      return _response(401, {
        'success': false,
        'message': 'Unauthorized',
        'data': null,
        'meta': <String, dynamic>{},
      });
    }
    return _response(200, {
      'success': true,
      'message': 'Success',
      'data': <String, dynamic>{},
      'meta': <String, dynamic>{},
    });
  }

  ResponseBody _response(int statusCode, Map<String, dynamic> body) {
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
