import 'api_exception.dart';
import 'api_response.dart';

JsonMap requireJsonMap(Object? value, String endpoint) {
  if (value is JsonMap) return value;
  if (value is Map) {
    final json = <String, dynamic>{};
    for (final entry in value.entries) {
      final key = entry.key;
      if (key is! String) {
        throw ApiException(
          message: 'Unexpected response data from $endpoint.',
          code: 'INVALID_RESPONSE_DATA',
        );
      }
      json[key] = entry.value;
    }
    return json;
  }
  throw ApiException(
    message: 'Unexpected response data from $endpoint.',
    code: 'INVALID_RESPONSE_DATA',
  );
}

List<JsonMap> requireJsonList(Object? value, String endpoint) {
  if (value is List) {
    return value.map((item) => requireJsonMap(item, endpoint)).toList();
  }
  throw ApiException(
    message: 'Unexpected list response from $endpoint.',
    code: 'INVALID_RESPONSE_DATA',
  );
}

String requireJsonString(JsonMap json, String key, String endpoint) {
  final value = json[key];
  if (value is String && value.isNotEmpty) return value;
  throw ApiException(
    message: 'Response from $endpoint did not include $key.',
    code: 'INVALID_RESPONSE_DATA',
  );
}
