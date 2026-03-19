part of 'ai_mood_bloc.dart';

abstract class AiMoodEvent extends Equatable {
  const AiMoodEvent();

  @override
  List<Object?> get props => [];
}

class GenerateAffirmation extends AiMoodEvent {
  final MoodEntity mood;

  const GenerateAffirmation(this.mood);

  @override
  List<Object?> get props => [mood];
}

