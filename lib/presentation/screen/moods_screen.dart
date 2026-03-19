import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zenpulse/presentation/bloc/moods/moods_bloc.dart';
import 'package:zenpulse/presentation/widget/mood_card.dart';
import 'package:zenpulse/presentation/widget/telegram_floating_bottom_nav.dart';

class MoodsScreen extends StatelessWidget {
  const MoodsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false, // allow content to scroll under floating bottom nav
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Настроения',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.92),
                fontWeight: FontWeight.w900,
                fontSize: MediaQuery.textScalerOf(context)
                    .scale(18)
                    .clamp(16, 22),
              ),
            ),
            SizedBox(height: MediaQuery.sizeOf(context).width < 420 ? 12 : 16),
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
                      padding: EdgeInsets.only(
                        bottom: TelegramFloatingBottomNav
                            .contentBottomPadding(context),
                      ),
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
          ],
        ),
      ),
    );
  }
}

