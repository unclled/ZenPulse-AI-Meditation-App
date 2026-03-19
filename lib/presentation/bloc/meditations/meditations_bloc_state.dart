part of 'meditations_bloc.dart';

abstract class MeditationsState extends Equatable {
  const MeditationsState();
}

class MeditationsInitial extends MeditationsState {
  const MeditationsInitial();

  @override
  List<Object?> get props => [];
}

class MeditationsLoading extends MeditationsState {
  const MeditationsLoading();

  @override
  List<Object?> get props => [];
}

class MeditationsLoaded extends MeditationsState {
  final List<MeditationEntity> meditations;

  const MeditationsLoaded({required this.meditations});

  @override
  List<Object?> get props => [meditations];
}

class MeditationsError extends MeditationsState {
  final String message;

  const MeditationsError({required this.message});

  @override
  List<Object?> get props => [message];
}

