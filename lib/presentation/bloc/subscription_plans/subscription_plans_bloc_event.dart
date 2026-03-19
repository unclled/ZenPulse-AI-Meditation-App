part of 'subscription_plans_bloc.dart';

abstract class SubscriptionPlansEvent extends Equatable {
  const SubscriptionPlansEvent();

  @override
  List<Object?> get props => [];
}

class LoadSubscriptionPlans extends SubscriptionPlansEvent {
  const LoadSubscriptionPlans();
}

