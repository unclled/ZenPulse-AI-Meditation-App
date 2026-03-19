part of 'moods_bloc.dart';

abstract class MoodsState extends Equatable {
  const MoodsState();
}

class MoodsInitial extends MoodsState {
  const MoodsInitial();

  @override
  List<Object?> get props => [];
}

class MoodsLoading extends MoodsState {
  const MoodsLoading();

  @override
  List<Object?> get props => [];
}

class MoodsLoaded extends MoodsState {
  final List<MoodEntity> moods;

  const MoodsLoaded({required this.moods});

  @override
  List<Object?> get props => [moods];
}

class MoodsError extends MoodsState {
  final String message;

  const MoodsError({required this.message});

  @override
  List<Object?> get props => [message];
}

