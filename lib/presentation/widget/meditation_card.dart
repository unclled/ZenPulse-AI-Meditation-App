import 'package:flutter/material.dart';
import 'package:zenpulse/domain/entities/MeditationEntity.dart';

class MeditationCard extends StatelessWidget {
  final MeditationEntity meditation;

  const MeditationCard({
    required this.meditation,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.self_improvement),
      title: Text(meditation.title),
      subtitle: Text('${meditation.durationMinutes} min'),
      trailing: meditation.isPremium
          ? const Icon(Icons.lock, color: Colors.orange)
          : null,
      onTap: () {
        // Placeholder for future meditation details flow.
      },
    );
  }
}

