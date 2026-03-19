import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zenpulse/presentation/bloc/subscription_plans/subscription_plans_bloc.dart';
import 'package:zenpulse/presentation/widget/subscription_plan_tile.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Subscription Plans'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: BlocBuilder<SubscriptionPlansBloc,
                  SubscriptionPlansState>(
                builder: (context, state) {
                  if (state is SubscriptionPlansLoading) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  if (state is SubscriptionPlansError) {
                    return Center(child: Text(state.message));
                  }
                  if (state is SubscriptionPlansLoaded) {
                    return ListView.separated(
                      itemCount: state.plans.length,
                      separatorBuilder: (_, __) => const Divider(),
                      itemBuilder: (context, index) {
                        return SubscriptionPlanTile(
                          plan: state.plans[index],
                        );
                      },
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => context.go('/'),
              child: const Text('Back to home'),
            ),
          ],
        ),
      ),
    );
  }
}

