import 'package:flutter/material.dart';
import 'package:zenpulse/domain/entities/SubscriptionPlanEntity.dart';

class SubscriptionPlanTile extends StatelessWidget {
  final SubscriptionPlanEntity plan;

  const SubscriptionPlanTile({
    required this.plan,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final String suffix =
        plan.period == 'year' ? '/year' : plan.period == 'month' ? '/month' : '';

    return ListTile(
      leading: Icon(
        plan.isBestValue ? Icons.star : Icons.credit_card,
        color: plan.isBestValue ? Colors.amber.shade700 : null,
      ),
      title: Text(plan.title),
      subtitle: Text('${plan.price.toStringAsFixed(2)} USD$suffix'),
      trailing: plan.isBestValue ? const Text('Best') : null,
    );
  }
}

