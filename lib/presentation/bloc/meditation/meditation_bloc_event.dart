part of 'meditation_bloc.dart';

abstract class MeditationEvent extends Equatable {
  const MeditationEvent();

  @override
  List<Object?> get props => [];
}

class LoadMeditations extends MeditationEvent {
  const LoadMeditations();
}

