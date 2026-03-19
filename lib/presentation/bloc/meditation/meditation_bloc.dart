import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:zenpulse/domain/entities/MeditationEntity.dart';
import 'package:zenpulse/domain/repositories/MeditationRepository.dart';

part 'meditation_bloc_event.dart';
part 'meditation_bloc_state.dart';

class MeditationBloc extends Bloc<MeditationEvent, MeditationState> {
  final MeditationRepository repository;

  MeditationBloc({
    required this.repository,
  }) : super(const MeditationLoading()) {
    on<LoadMeditations>(_onLoadMeditations);
  }

  Future<void> _onLoadMeditations(
    LoadMeditations event,
    Emitter<MeditationState> emit,
  ) async {
    emit(const MeditationLoading());
    try {
      final List<MeditationEntity> meditations =
          await repository.getMeditations();
      emit(MeditationLoaded(meditations: meditations));
    } catch (e) {
      emit(MeditationError(message: e.toString()));
    }
  }
}

