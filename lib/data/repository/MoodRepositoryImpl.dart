import 'package:zenpulse/data/datasources/mock_data_source.dart';
import 'package:zenpulse/domain/entities/MoodEntity.dart';
import 'package:zenpulse/domain/repositories/MoodRepository.dart';

import '../model/MoodModel.dart';

class MoodRepositoryImpl implements MoodRepository {
  final MockDataSource dataSource;

  const MoodRepositoryImpl(this.dataSource);

  @override
  Future<List<MoodEntity>> getMoods() async {
    final List<MoodModel> models = await dataSource.fetchMoods();
    return models.map((m) => m.toEntity()).toList(growable: false);
  }
}

