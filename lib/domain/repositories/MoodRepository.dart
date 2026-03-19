import 'package:zenpulse/domain/entities/MoodEntity.dart';

abstract class MoodRepository {
  Future<List<MoodEntity>> getMoods();
}

