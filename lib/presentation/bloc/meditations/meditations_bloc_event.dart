part of 'meditations_bloc.dart';

abstract class MeditationsEvent extends Equatable {
  const MeditationsEvent();

  @override
  List<Object?> get props => [];
}

class LoadMeditations extends MeditationsEvent {
  const LoadMeditations();
}

