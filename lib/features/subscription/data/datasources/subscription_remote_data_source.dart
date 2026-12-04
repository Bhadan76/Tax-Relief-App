import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';

class SubscriptionRemoteDataSource {
  const SubscriptionRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  static final _publicRequest = Options(
    extra: {ApiClient.skipAuthenticationExtra: true},
  );

  Future<Object?> getPlans() async {
    final response = await _apiClient.get('plans', options: _publicRequest);
    return response.data;
  }

  Future<Object?> getSubscription() async {
    final response = await _apiClient.get('subscription');
    return response.data;
  }

  Future<Object?> restorePurchases() async {
    final response = await _apiClient.post('subscription/restore');
    return response.data;
  }

  Future<Object?> activateDevelopmentPlan(String planKey) async {
    final response = await _apiClient.post(
      'subscription/dev-activate',
      data: {'planKey': planKey},
    );
    return response.data;
  }

  Future<Object?> cancelDevelopmentSubscription() async {
    final response = await _apiClient.post('subscription/dev-cancel');
    return response.data;
  }
}
