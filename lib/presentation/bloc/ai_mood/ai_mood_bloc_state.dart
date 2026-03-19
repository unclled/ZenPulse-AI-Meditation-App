part of 'ai_mood_bloc.dart';

abstract class AiMoodState extends Equatable {
  const AiMoodState();
}

class AiMoodInitial extends AiMoodState {
  const AiMoodInitial();

  @override
  List<Object?> get props => [];
}

class AiMoodGenerating extends AiMoodState {
  const AiMoodGenerating();

  @override
  List<Object?> get props => [];
}

class AiMoodGenerated extends AiMoodState {
  final String text;

  const AiMoodGenerated({required this.text});

  @override
  List<Object?> get props => [text];
}

