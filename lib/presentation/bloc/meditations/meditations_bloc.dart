import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:zenpulse/domain/entities/MeditationEntity.dart';
import 'package:zenpulse/domain/repositories/MeditationRepository.dart';

part 'meditations_bloc_event.dart';
part 'meditations_bloc_state.dart';

class MeditationsBloc extends Bloc<MeditationsEvent, MeditationsState> {
  final MeditationRepository repository;

  MeditationsBloc({
    required this.repository,
  }) : super(const MeditationsInitial()) {
    on<LoadMeditations>(_onLoadMeditations);
  }

  Future<void> _onLoadMeditations(
    LoadMeditations event,
    Emitter<MeditationsState> emit,
  ) async {
    emit(const MeditationsLoading());
    try {
      final List<MeditationEntity> meditations =
          await repository.getMeditations();
      emit(MeditationsLoaded(meditations: meditations));
    } catch (e) {
      emit(MeditationsError(message: e.toString()));
    }
  }
}

