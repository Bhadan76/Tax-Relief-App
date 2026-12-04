abstract final class ApiConfig {
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://data-kinfolk-stopper.ngrok-free.dev/api/v1/',
  );
  static const Duration connectTimeout = Duration(seconds: 20);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);
  static const bool allowDevelopmentSubscriptionActions = bool.fromEnvironment(
    'ALLOW_DEV_SUBSCRIPTION_ENDPOINTS',
    defaultValue: false,
  );
}
