part of 'subscription_plans_bloc.dart';

abstract class SubscriptionPlansState extends Equatable {
  const SubscriptionPlansState();
}

class SubscriptionPlansInitial extends SubscriptionPlansState {
  const SubscriptionPlansInitial();

  @override
  List<Object?> get props => [];
}

class SubscriptionPlansLoading extends SubscriptionPlansState {
  const SubscriptionPlansLoading();

  @override
  List<Object?> get props => [];
}

class SubscriptionPlansLoaded extends SubscriptionPlansState {
  final List<SubscriptionPlanEntity> plans;

  const SubscriptionPlansLoaded({required this.plans});

  @override
  List<Object?> get props => [plans];
}

class SubscriptionPlansError extends SubscriptionPlansState {
  final String message;

  const SubscriptionPlansError({required this.message});

  @override
  List<Object?> get props => [message];
}

