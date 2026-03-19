part of 'meditation_bloc.dart';

abstract class MeditationState extends Equatable {
  const MeditationState();
}

class MeditationLoading extends MeditationState {
  const MeditationLoading();

  @override
  List<Object?> get props => [];
}

class MeditationLoaded extends MeditationState {
  final List<MeditationEntity> meditations;

  const MeditationLoaded({required this.meditations});

  @override
  List<Object?> get props => [meditations];
}

class MeditationError extends MeditationState {
  final String message;

  const MeditationError({required this.message});

  @override
  List<Object?> get props => [message];
}

