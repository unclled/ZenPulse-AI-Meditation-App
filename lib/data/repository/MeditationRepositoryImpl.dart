import 'package:zenpulse/data/datasources/mock_data_source.dart';
import 'package:zenpulse/domain/entities/MeditationEntity.dart';
import 'package:zenpulse/domain/repositories/MeditationRepository.dart';

import '../model/MeditationModel.dart';

class MeditationRepositoryImpl implements MeditationRepository {
  final MockDataSource dataSource;

  const MeditationRepositoryImpl(this.dataSource);

  @override
  Future<List<MeditationEntity>> getMeditations() async {
    final List<MeditationModel> models = await dataSource.fetchMeditations();
    return models.map((m) => m.toEntity()).toList(growable: false);
  }
}

