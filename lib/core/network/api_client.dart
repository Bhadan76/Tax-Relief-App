import 'package:get/get.dart';

/// Base REST API client powered by GetConnect.
///
/// Configure [baseApiUrl] and bearer token injection once backend endpoints
/// are provided in the API integration phase.
class ApiClient extends GetConnect {
  ApiClient({this.baseApiUrl = ''});

  final String baseApiUrl;
  String? _authToken;

  @override
  void onInit() {
    httpClient.baseUrl = baseApiUrl;
    httpClient.timeout = const Duration(seconds: 20);
    httpClient.addRequestModifier<dynamic>((request) {
      request.headers['Accept'] = 'application/json';
      if (_authToken != null && _authToken!.isNotEmpty) {
        request.headers['Authorization'] = 'Bearer $_authToken';
      }
      return request;
    });
    super.onInit();
  }

  void setAuthToken(String? token) {
    _authToken = token;
  }

  bool get isConfigured => baseApiUrl.isNotEmpty;
}
