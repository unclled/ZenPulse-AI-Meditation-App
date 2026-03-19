import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:zenpulse/domain/entities/MoodEntity.dart';
import 'package:zenpulse/domain/repositories/MoodRepository.dart';

part 'ai_mood_bloc_event.dart';
part 'ai_mood_bloc_state.dart';

class AiMoodBloc extends Bloc<AiMoodEvent, AiMoodState> {
  final MoodRepository moodRepository;

  AiMoodBloc({
    required this.moodRepository,
  }) : super(const AiMoodInitial()) {
    on<GenerateAffirmation>(_onGenerateAffirmation);
  }

  Future<void> _onGenerateAffirmation(
    GenerateAffirmation event,
    Emitter<AiMoodState> emit,
  ) async {
    emit(const AiMoodGenerating());

    // Imitate AI generation delay.
    await Future<void>.delayed(const Duration(milliseconds: 1500));

    try {
      final moods = await moodRepository.getMoods();
      MoodEntity? matched;
      for (final m in moods) {
        if (m.id == event.mood.id || m.emoji == event.mood.emoji) {
          matched = m;
          break;
        }
      }

      final String text = (matched?.affirmation.isNotEmpty == true)
          ? matched!.affirmation
          : event.mood.affirmation;

      emit(AiMoodGenerated(text: text));
    } catch (e) {
      // If repository fails, still return something stable.
      emit(AiMoodGenerated(text: event.mood.affirmation));
    }
  }
}

