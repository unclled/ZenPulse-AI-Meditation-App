part of 'subscription_bloc.dart';

abstract class SubscriptionState extends Equatable {
  const SubscriptionState();
}

class SubscriptionInitial extends SubscriptionState {
  const SubscriptionInitial();

  bool get isSubscribed => false;

  @override
  List<Object?> get props => [];
}

class SubscriptionLoading extends SubscriptionState {
  const SubscriptionLoading();

  @override
  List<Object?> get props => [];
}

class SubscriptionSubscribed extends SubscriptionState {
  final bool isSubscribed;

  const SubscriptionSubscribed({required this.isSubscribed});

  @override
  List<Object?> get props => [isSubscribed];
}

class SubscriptionUnsubscribed extends SubscriptionState {
  final bool isSubscribed;

  const SubscriptionUnsubscribed({required this.isSubscribed});

  @override
  List<Object?> get props => [isSubscribed];
}

