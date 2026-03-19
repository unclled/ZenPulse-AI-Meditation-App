class SubscriptionPlanEntity {
  final String id;
  final String title;
  final double price;
  final String period; // 'month' or 'year'
  final bool isBestValue;

  SubscriptionPlanEntity({required this.id, required this.title, required this.price, required this.period, required this.isBestValue});
}