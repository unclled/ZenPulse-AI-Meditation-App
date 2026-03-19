part of 'moods_bloc.dart';

abstract class MoodsEvent extends Equatable {
  const MoodsEvent();

  @override
  List<Object?> get props => [];
}

class LoadMoods extends MoodsEvent {
  const LoadMoods();
}

