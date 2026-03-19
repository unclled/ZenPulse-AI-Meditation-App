import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'subscription_event.dart';
part 'subscription_state.dart';

class SubscriptionBloc extends Bloc<SubscriptionEvent, SubscriptionState> {
  SubscriptionBloc() : super(const SubscriptionInitial()) {
    on<CheckSubscription>(_onCheckSubscription);
    on<PurchaseSubscription>(_onPurchaseSubscription);
  }

  Future<void> _onCheckSubscription(
    CheckSubscription event,
    Emitter<SubscriptionState> emit,
  ) async {
    emit(const SubscriptionLoading());

    // Mock: by default user is not subscribed.
    emit(const SubscriptionUnsubscribed(isSubscribed: false));
  }

  Future<void> _onPurchaseSubscription(
    PurchaseSubscription event,
    Emitter<SubscriptionState> emit,
  ) async {
    emit(const SubscriptionLoading());

    // Mock purchase delay.
    await Future<void>.delayed(const Duration(seconds: 1));
    emit(const SubscriptionSubscribed(isSubscribed: true));
  }
}

