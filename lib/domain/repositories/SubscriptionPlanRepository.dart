import 'package:zenpulse/domain/entities/SubscriptionPlanEntity.dart';

abstract class SubscriptionPlanRepository {
  Future<List<SubscriptionPlanEntity>> getSubscriptionPlans();
}

