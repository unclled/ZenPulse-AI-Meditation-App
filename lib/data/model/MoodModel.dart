import 'package:zenpulse/domain/entities/MoodEntity.dart';

class MoodModel {
  final String id;
  final String emoji;
  final String label;
  final String affirmation;

  const MoodModel({
    required this.id,
    required this.emoji,
    required this.label,
    required this.affirmation,
  });

  MoodEntity toEntity() {
    return MoodEntity(
      id: id,
      emoji: emoji,
      label: label,
      affirmation: affirmation,
    );
  }
}

