// features/paywall/domain/models/subscription_plan.dart
class SubscriptionPlan {
  final String id;
  final String title;
  final int price; // в рублях
  final String period;
  final int pricePerMonth;
  final String description;
  final bool isBestValue;
  final int? discount;

  SubscriptionPlan({
    required this.id,
    required this.title,
    required this.price,
    required this.period,
    required this.pricePerMonth,
    required this.description,
    this.isBestValue = false,
    this.discount,
  });

  String get formattedPrice => '${price} ₽';
  String get formattedPricePerMonth => '${pricePerMonth} ₽/мес';
}
