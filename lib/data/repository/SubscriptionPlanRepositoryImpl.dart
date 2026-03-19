import 'package:zenpulse/data/datasources/mock_data_source.dart';
import 'package:zenpulse/domain/entities/SubscriptionPlanEntity.dart';
import 'package:zenpulse/domain/repositories/SubscriptionPlanRepository.dart';

import '../model/SubscriptionPlanModel.dart';

class SubscriptionPlanRepositoryImpl implements SubscriptionPlanRepository {
  final MockDataSource dataSource;

  const SubscriptionPlanRepositoryImpl(this.dataSource);

  @override
  Future<List<SubscriptionPlanEntity>> getSubscriptionPlans() async {
    final List<SubscriptionPlanModel> models =
        await dataSource.fetchSubscriptionPlans();
    return models.map((m) => m.toEntity()).toList(growable: false);
  }
}

