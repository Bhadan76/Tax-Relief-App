import '../../../../core/network/api_exception.dart';
import '../../../../core/network/api_json.dart';
import '../../../../core/network/api_response.dart';
import '../../../articles/data/models/tax_article_model.dart';
import '../../../authentication/data/models/user_profile_model.dart';
import 'tax_activity_model.dart';

class HomeDashboardModel {
  const HomeDashboardModel({
    required this.profile,
    required this.suggestions,
    required this.recentActivities,
    required this.resourceCategories,
    required this.articles,
  });

  final UserProfileModel profile;
  final List<String> suggestions;
  final List<TaxActivityModel> recentActivities;
  final List<String> resourceCategories;
  final List<TaxArticleModel> articles;

  factory HomeDashboardModel.fromJson(JsonMap json) {
    final profileValue = json['profile'] ?? json['user'];
    final profile = profileValue is JsonMap
        ? UserProfileModel.fromJson(profileValue)
        : UserProfileModel.empty;
    final banner = json['planBanner'];
    final bannerTime = banner is JsonMap
        ? banner['trialTimeRemaining'] as String?
        : null;
    final effectiveProfile = bannerTime == null
        ? profile
        : profile.copyWith(trialTimeRemaining: bannerTime);

    return HomeDashboardModel(
      profile: effectiveProfile,
      suggestions: _stringValues(json['suggestions'], '/home.suggestions'),
      recentActivities: _activityValues(
        json['recentChats'] ?? json['recentActivities'],
      ),
      resourceCategories: _categoryValues(
        json['articleCategories'] ?? json['categories'],
      ),
      articles: _articleValues(json['articles']),
    );
  }

  static List<String> _stringValues(Object? value, String endpoint) {
    if (value == null) return const [];
    if (value is List<String>) return value;
    if (value is List) {
      return value.map((item) {
        if (item is String) return item;
        if (item is JsonMap && item['text'] is String) {
          return item['text'] as String;
        }
        throw const ApiException(
          message: 'Unexpected suggestion data from /home.',
          code: 'INVALID_RESPONSE_DATA',
        );
      }).toList();
    }
    throw ApiException(
      message: 'Unexpected list response from $endpoint.',
      code: 'INVALID_RESPONSE_DATA',
    );
  }

  static List<TaxActivityModel> _activityValues(Object? value) {
    if (value == null) return const [];
    return requireJsonList(
      value,
      '/home recent chats',
    ).map(TaxActivityModel.fromJson).toList();
  }

  static List<String> _categoryValues(Object? value) {
    if (value == null) return const ['All'];
    if (value is List) {
      return value.map((item) {
        if (item is String) return item;
        if (item is JsonMap && item['name'] is String) {
          return item['name'] as String;
        }
        throw const ApiException(
          message: 'Unexpected article category data from /home.',
          code: 'INVALID_RESPONSE_DATA',
        );
      }).toList();
    }
    throw const ApiException(
      message: 'Unexpected article categories from /home.',
      code: 'INVALID_RESPONSE_DATA',
    );
  }

  static List<TaxArticleModel> _articleValues(Object? value) {
    if (value == null) return const [];
    return requireJsonList(
      value,
      '/home articles',
    ).map(TaxArticleModel.fromJson).toList();
  }
}
