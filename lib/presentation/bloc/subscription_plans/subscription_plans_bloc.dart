import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:zenpulse/domain/entities/SubscriptionPlanEntity.dart';
import 'package:zenpulse/domain/repositories/SubscriptionPlanRepository.dart';

part 'subscription_plans_bloc_event.dart';
part 'subscription_plans_bloc_state.dart';

class SubscriptionPlansBloc
    extends Bloc<SubscriptionPlansEvent, SubscriptionPlansState> {
  final SubscriptionPlanRepository repository;

  SubscriptionPlansBloc({
    required this.repository,
  }) : super(const SubscriptionPlansInitial()) {
    on<LoadSubscriptionPlans>(_onLoadSubscriptionPlans);
  }

  Future<void> _onLoadSubscriptionPlans(
    LoadSubscriptionPlans event,
    Emitter<SubscriptionPlansState> emit,
  ) async {
    emit(const SubscriptionPlansLoading());
    try {
      final List<SubscriptionPlanEntity> plans =
          await repository.getSubscriptionPlans();
      emit(SubscriptionPlansLoaded(plans: plans));
    } catch (e) {
      emit(SubscriptionPlansError(message: e.toString()));
    }
  }
}

