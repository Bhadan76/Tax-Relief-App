import '../../../../core/network/api_response.dart';

/// Subscription tier card data for Choose Subscription / Upgrade flows.
class SubscriptionPlanModel {
  const SubscriptionPlanModel({
    required this.id,
    required this.name,
    required this.monthlyPrice,
    required this.annualPrice,
    required this.badgeLabel,
    required this.annualBadgeLabel,
    required this.features,
    this.isPremium = false,
  });

  final String id;
  final String name;
  final String monthlyPrice;
  final String annualPrice;
  final String badgeLabel;
  final String annualBadgeLabel;
  final List<String> features;
  final bool isPremium;

  factory SubscriptionPlanModel.fromJson(JsonMap json) {
    final features = json['features'];
    return SubscriptionPlanModel(
      id: (json['key'] ?? json['id'])?.toString() ?? '',
      name: json['name'] as String? ?? '',
      monthlyPrice: json['monthlyPrice']?.toString() ?? '',
      annualPrice: json['annualPrice']?.toString() ?? '',
      badgeLabel: json['badgeLabel'] as String? ?? '',
      annualBadgeLabel: json['annualBadgeLabel'] as String? ?? '',
      features: features is List
          ? features.whereType<String>().toList()
          : const [],
      isPremium: json['isPremium'] as bool? ?? false,
    );
  }
}

/// Active subscription overview model.
class SubscriptionDetailsModel {
  static const empty = SubscriptionDetailsModel(
    planName: '',
    statusLabel: '',
    price: '',
    periodLabel: '',
    renewalNote: '',
    startedAt: '',
    nextBillingAt: '',
    autoRenew: false,
    billedThrough: '',
  );

  const SubscriptionDetailsModel({
    required this.planName,
    required this.statusLabel,
    required this.price,
    required this.periodLabel,
    required this.renewalNote,
    required this.startedAt,
    required this.nextBillingAt,
    required this.autoRenew,
    required this.billedThrough,
  });

  final String planName;
  final String statusLabel;
  final String price;
  final String periodLabel;
  final String renewalNote;
  final String startedAt;
  final String nextBillingAt;
  final bool autoRenew;
  final String billedThrough;

  factory SubscriptionDetailsModel.fromJson(JsonMap json) {
    return SubscriptionDetailsModel(
      planName: json['planName'] as String? ?? '',
      statusLabel: json['status'] as String? ?? '',
      price: json['price']?.toString() ?? '',
      periodLabel: json['periodLabel'] as String? ?? '',
      renewalNote: json['renewalNote'] as String? ?? '',
      startedAt: json['startedAt'] as String? ?? '',
      nextBillingAt: json['nextBillingAt'] as String? ?? '',
      autoRenew: json['autoRenew'] as bool? ?? false,
      billedThrough: json['billedThrough'] as String? ?? '',
    );
  }

  SubscriptionDetailsModel copyWith({bool? autoRenew, String? renewalNote}) {
    return SubscriptionDetailsModel(
      planName: planName,
      statusLabel: statusLabel,
      price: price,
      periodLabel: periodLabel,
      renewalNote: renewalNote ?? this.renewalNote,
      startedAt: startedAt,
      nextBillingAt: nextBillingAt,
      autoRenew: autoRenew ?? this.autoRenew,
      billedThrough: billedThrough,
    );
  }
}
