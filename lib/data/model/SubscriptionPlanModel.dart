import 'package:zenpulse/domain/entities/SubscriptionPlanEntity.dart';

class SubscriptionPlanModel {
  final String id;
  final String title;
  final double price;
  final String period; // 'month' or 'year'
  final bool isBestValue;
  final List<String> benefits; // <-- Новое поле для преимуществ

  const SubscriptionPlanModel({
    required this.id,
    required this.title,
    required this.price,
    required this.period,
    required this.isBestValue,
    required this.benefits, // <-- Обязательный параметр
  });

  SubscriptionPlanEntity toEntity() {
    return SubscriptionPlanEntity(
      id: id,
      title: title,
      price: price,
      period: period,
      isBestValue: isBestValue,
      benefits: benefits, // <-- Передаем в Entity
    );
  }
}