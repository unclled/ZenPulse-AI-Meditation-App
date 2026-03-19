import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zenpulse/presentation/bloc/meditations/meditations_bloc.dart';
import 'package:zenpulse/presentation/widget/meditation_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ZenPulse'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Meditations',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: BlocBuilder<MeditationsBloc, MeditationsState>(
                builder: (context, state) {
                  if (state is MeditationsLoading) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  if (state is MeditationsError) {
                    return Center(child: Text(state.message));
                  }
                  if (state is MeditationsLoaded) {
                    return ListView.separated(
                      itemCount: state.meditations.length,
                      separatorBuilder: (_, __) => const Divider(),
                      itemBuilder: (context, index) {
                        final meditation = state.meditations[index];
                        return MeditationCard(meditation: meditation);
                      },
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => context.go('/moods'),
                    child: const Text('Moods'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => context.go('/subscription'),
                    child: const Text('Plans'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

