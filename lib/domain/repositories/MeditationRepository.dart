import 'package:zenpulse/domain/entities/MeditationEntity.dart';

abstract class MeditationRepository {
  Future<List<MeditationEntity>> getMeditations();
}

