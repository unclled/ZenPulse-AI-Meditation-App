part of 'subscription_bloc.dart';

abstract class SubscriptionEvent extends Equatable {
  const SubscriptionEvent();

  @override
  List<Object?> get props => [];
}

class CheckSubscription extends SubscriptionEvent {
  const CheckSubscription();
}

class PurchaseSubscription extends SubscriptionEvent {
  const PurchaseSubscription();
}

