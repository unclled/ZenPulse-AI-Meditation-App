import 'package:flutter/material.dart';
import 'package:zenpulse/domain/entities/MoodEntity.dart';

class MoodCard extends StatelessWidget {
  final MoodEntity mood;

  const MoodCard({
    required this.mood,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Text(mood.emoji, style: const TextStyle(fontSize: 24)),
      title: Text(mood.label),
      subtitle: Text(
        mood.affirmation,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      onTap: () {
        // Placeholder for future mood details.
      },
    );
  }
}

