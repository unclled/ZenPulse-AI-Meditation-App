import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zenpulse/presentation/bloc/moods/moods_bloc.dart';
import 'package:zenpulse/presentation/widget/mood_card.dart';

class MoodsScreen extends StatelessWidget {
  const MoodsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Choose Your Mood'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: BlocBuilder<MoodsBloc, MoodsState>(
                builder: (context, state) {
                  if (state is MoodsLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is MoodsError) {
                    return Center(child: Text(state.message));
                  }
                  if (state is MoodsLoaded) {
                    return ListView.separated(
                      itemCount: state.moods.length,
                      separatorBuilder: (_, __) => const Divider(),
                      itemBuilder: (context, index) {
                        return MoodCard(mood: state.moods[index]);
                      },
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => context.go('/'),
              child: const Text('Back to home'),
            ),
          ],
        ),
      ),
    );
  }
}

