class MeditationEntity {
  final String id;
  final String title;
  final int durationMinutes;
  final String imageUrl;
  final bool isPremium;

  MeditationEntity({required this.id, required this.title, required this.durationMinutes, required this.imageUrl, required this.isPremium});
}