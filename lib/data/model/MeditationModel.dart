import 'package:zenpulse/domain/entities/MeditationEntity.dart';

class MeditationModel {
  final String id;
  final String title;
  final int durationMinutes;
  final String imageUrl;
  final bool isPremium;

  const MeditationModel({
    required this.id,
    required this.title,
    required this.durationMinutes,
    required this.imageUrl,
    required this.isPremium,
  });

  MeditationEntity toEntity() {
    return MeditationEntity(
      id: id,
      title: title,
      durationMinutes: durationMinutes,
      imageUrl: imageUrl,
      isPremium: isPremium,
    );
  }
}

