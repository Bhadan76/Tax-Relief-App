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
}

/// Active subscription overview model.
class SubscriptionDetailsModel {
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
