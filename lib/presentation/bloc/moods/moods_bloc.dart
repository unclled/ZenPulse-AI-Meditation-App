import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:zenpulse/domain/entities/MoodEntity.dart';
import 'package:zenpulse/domain/repositories/MoodRepository.dart';

part 'moods_bloc_event.dart';
part 'moods_bloc_state.dart';

class MoodsBloc extends Bloc<MoodsEvent, MoodsState> {
  final MoodRepository repository;

  MoodsBloc({
    required this.repository,
  }) : super(const MoodsInitial()) {
    on<LoadMoods>(_onLoadMoods);
  }

  Future<void> _onLoadMoods(
    LoadMoods event,
    Emitter<MoodsState> emit,
  ) async {
    emit(const MoodsLoading());
    try {
      final List<MoodEntity> moods = await repository.getMoods();
      emit(MoodsLoaded(moods: moods));
    } catch (e) {
      emit(MoodsError(message: e.toString()));
    }
  }
}

