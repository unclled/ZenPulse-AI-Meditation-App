import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zenpulse/core/theme.dart';
import 'package:zenpulse/domain/entities/MeditationEntity.dart';
import 'package:zenpulse/domain/entities/MoodEntity.dart';
import 'package:zenpulse/presentation/bloc/ai_mood/ai_mood_bloc.dart';
import 'package:zenpulse/presentation/bloc/meditations/meditations_bloc.dart';
import 'package:zenpulse/presentation/bloc/subscription/subscription_bloc.dart';
import 'package:zenpulse/presentation/widget/glass_container.dart';
import 'package:zenpulse/presentation/widget/telegram_floating_bottom_nav.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _breathController;

  @override
  void initState() {
    super.initState();
    _breathController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _breathController.dispose();
    super.dispose();
  }

  Future<void> _openMoodPicker() async {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (bottomSheetContext) {
        return _MoodPickerSheet(
          breathController: _breathController,
        );
      },
    );
  }

  Widget _buildStatusBar(AiMoodState state, bool isSmall) {
    final bool show = state is AiMoodGenerating;

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 260),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeIn,
      child: show
          ? SizedBox(
              key: const ValueKey('status_visible'),
              height: isSmall ? 44 : 46,
              child: const _GeneratingStatusBar(),
            )
          : SizedBox(
              key: const ValueKey('status_hidden'),
              height: 0,
            ),
    );
  }

  Widget _buildAiContent(AiMoodState state, bool isSmall) {
    final Widget content;

    if (state is AiMoodInitial) {
      content = _BreathingMoodButton(
        breathController: _breathController,
        questionText: 'Как ваше настроение сегодня?',
        onPressed: _openMoodPicker,
        isSmall: isSmall,
      );
    } else if (state is AiMoodGenerating) {
      content = GlassContainer(
        padding: EdgeInsets.symmetric(horizontal: isSmall ? 14 : 18, vertical: isSmall ? 14 : 16),
        backgroundOpacity: 0.09,
        borderRadius: ZenPulseColors.glassRadius,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Подбираем медитацию',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.95),
                fontSize: isSmall ? 16 : 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 10),
            const Center(
              child: SizedBox(
                height: 26,
                width: 26,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          ],
        ),
      );
    } else if (state is AiMoodGenerated) {
      content = GlassContainer(
        padding: EdgeInsets.symmetric(horizontal: isSmall ? 14 : 18, vertical: isSmall ? 16 : 18),
        backgroundOpacity: 0.11,
        borderRadius: ZenPulseColors.glassRadius,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Ваше настроение',
              style: TextStyle(
                color: ZenPulseColors.accent.withValues(alpha: 0.95),
                fontSize: isSmall ? 14 : 16,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              state.text,
              maxLines: 7,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.94),
                fontSize: isSmall ? 15 : 17,
                height: 1.4,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      );
    } else {
      content = const SizedBox.shrink();
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 320),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      child: Container(
        key: ValueKey(state.runtimeType),
        alignment: Alignment.topCenter,
        child: content,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false, // allow content to flow under floating bottom nav
      child: LayoutBuilder(
        builder: (context, constraints) {
          final bool isSmall = constraints.maxWidth < 420;
          final double pagePadding = isSmall ? 16 : 24;

          return Column(
            children: [
              BlocBuilder<AiMoodBloc, AiMoodState>(
                builder: (context, state) {
                  return _buildStatusBar(state, isSmall);
                },
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: pagePadding,
                    vertical: isSmall ? 14 : 18,
                  ),
                  child: Column(
                    children: [
                      BlocBuilder<AiMoodBloc, AiMoodState>(
                        builder: (context, state) {
                          return _buildAiContent(state, isSmall);
                        },
                      ),
                      SizedBox(height: isSmall ? 18 : 22),
                      _MeditationsSection(
                        isSmall: isSmall,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _GeneratingStatusBar extends StatelessWidget {
  const _GeneratingStatusBar();

  @override
  Widget build(BuildContext context) {
    final bool isSmall = MediaQuery.sizeOf(context).width < 420;

    return Align(
      alignment: Alignment.topCenter,
      child: GlassContainer(
        padding: EdgeInsets.symmetric(horizontal: isSmall ? 12 : 16, vertical: isSmall ? 10 : 12),
        backgroundOpacity: 0.06,
        borderRadius: 16,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                'Генерируем медитацию под ваше настроение...',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.9),
                  fontSize: isSmall ? 13 : 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 10),
            const SizedBox(
              height: 18,
              width: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ],
        ),
      ),
    );
  }
}

class _BreathingMoodButton extends StatelessWidget {
  const _BreathingMoodButton({
    required this.breathController,
    required this.questionText,
    required this.onPressed,
    required this.isSmall,
  });

  final AnimationController breathController;
  final String questionText;
  final VoidCallback onPressed;
  final bool isSmall;

  @override
  Widget build(BuildContext context) {
    final double minScale = isSmall ? 0.98 : 0.985;
    final double maxScale = isSmall ? 1.02 : 1.025;

    return GestureDetector(
      onTap: onPressed,
      behavior: HitTestBehavior.opaque,
      child: AnimatedBuilder(
      animation: breathController,
      builder: (context, _) {
        final double t = breathController.value;
        final double glowAlpha = 0.25 + 0.2 * t;
        final double blurRadius = 18 + 12 * t;

        return Transform.scale(
          scale: (minScale + (maxScale - minScale) * t),
          child: DecoratedBox(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: ZenPulseColors.accent.withValues(alpha: glowAlpha),
                  blurRadius: blurRadius,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: GlassContainer(
              padding: EdgeInsets.symmetric(
                horizontal: isSmall ? 16 : 18,
                vertical: isSmall ? 18 : 22,
              ),
              backgroundOpacity: 0.08,
              borderRadius: ZenPulseColors.glassRadius,
              child: Center(
                child: Text(
                  questionText,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: isSmall ? 18 : 22,
                    height: 1.2,
                    letterSpacing: 0.2,
                  ),
                ),
              ),
            ),
          ),
        );
      },
      ),
    );
  }
}

class _MoodPickerSheet extends StatefulWidget {
  const _MoodPickerSheet({
    required this.breathController,
  });

  final AnimationController breathController;

  @override
  State<_MoodPickerSheet> createState() => _MoodPickerSheetState();
}

class _MoodPickerSheetState extends State<_MoodPickerSheet> {
  String? _selectedEmoji;

  void _selectMood(BuildContext context, MoodEntity mood, String emoji) {
    final aiMoodBloc = context.read<AiMoodBloc>();
    final navigator = Navigator.of(context);
    setState(() {
      _selectedEmoji = emoji;
    });

    Future<void>.delayed(const Duration(milliseconds: 260)).then((_) {
      if (!mounted) return;
      aiMoodBloc.add(GenerateAffirmation(mood));
      navigator.pop();
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isSmall = MediaQuery.sizeOf(context).width < 420;
    final List<MoodEntity> moods = [
      MoodEntity(id: 'm1', emoji: '😌', label: 'Спокойствие', affirmation: ''),
      MoodEntity(id: 'm2', emoji: '😤', label: 'Стресс', affirmation: ''),
      MoodEntity(id: 'm3', emoji: '😔', label: 'Грусть', affirmation: ''),
    ];

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          isSmall ? 16 : 22,
          isSmall ? 14 : 18,
          isSmall ? 16 : 22,
          isSmall ? 18 : 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Выберите настроение',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.9),
                  fontSize: isSmall ? 16 : 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            SizedBox(height: isSmall ? 12 : 16),
            GlassContainer(
              padding: EdgeInsets.symmetric(
                horizontal: isSmall ? 10 : 12,
                vertical: isSmall ? 12 : 14,
              ),
              backgroundOpacity: 0.09,
              borderRadius: ZenPulseColors.glassRadius,
              child: Column(
                children: [
                  _MoodEmojiButton(
                    isSmall: isSmall,
                    emoji: moods[0].emoji,
                    selected: _selectedEmoji == moods[0].emoji,
                    onTap: () => _selectMood(context, moods[0], moods[0].emoji),
                  ),
                  SizedBox(height: isSmall ? 10 : 12),
                  _MoodEmojiButton(
                    isSmall: isSmall,
                    emoji: moods[1].emoji,
                    selected: _selectedEmoji == moods[1].emoji,
                    onTap: () => _selectMood(context, moods[1], moods[1].emoji),
                  ),
                  SizedBox(height: isSmall ? 10 : 12),
                  _MoodEmojiButton(
                    isSmall: isSmall,
                    emoji: moods[2].emoji,
                    selected: _selectedEmoji == moods[2].emoji,
                    onTap: () => _selectMood(context, moods[2], moods[2].emoji),
                  ),
                ],
              ),
            ),
            SizedBox(height: isSmall ? 10 : 14),
            GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Text(
                  'Отмена',
                  style: TextStyle(
                    color: ZenPulseColors.accent.withValues(alpha: 0.85),
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MoodEmojiButton extends StatelessWidget {
  const _MoodEmojiButton({
    required this.emoji,
    required this.onTap,
    required this.selected,
    required this.isSmall,
  });

  final String emoji;
  final VoidCallback onTap;
  final bool selected;
  final bool isSmall;

  @override
  Widget build(BuildContext context) {
    final double size = isSmall ? 64 : 72;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(ZenPulseColors.glassRadius),
          boxShadow: [
            if (selected)
              BoxShadow(
                color: ZenPulseColors.accent.withValues(alpha: 0.45),
                blurRadius: 26,
                spreadRadius: 1,
              )
          ],
        ),
        child: GlassContainer(
          padding: EdgeInsets.zero,
          borderRadius: ZenPulseColors.glassRadius,
          backgroundOpacity: selected ? 0.16 : 0.1,
          child: SizedBox(
            height: size,
            width: double.infinity,
            child: Center(
              child: Text(
                emoji,
                style: TextStyle(
                  fontSize: isSmall ? 34 : 38,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MeditationsSection extends StatelessWidget {
  const _MeditationsSection({required this.isSmall});

  final bool isSmall;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: BlocBuilder<SubscriptionBloc, SubscriptionState>(
        builder: (context, subscriptionState) {
          final bool isSubscribed =
              subscriptionState is SubscriptionSubscribed &&
                  subscriptionState.isSubscribed;

          return BlocBuilder<MeditationsBloc, MeditationsState>(
            builder: (context, meditationsState) {
              if (meditationsState is MeditationsLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (meditationsState is MeditationsError) {
                return Center(child: Text(meditationsState.message));
              }
              if (meditationsState is MeditationsLoaded) {
                final items = meditationsState.meditations;

                return ListView.separated(
                  padding: EdgeInsets.only(
                    bottom: TelegramFloatingBottomNav.contentBottomPadding(context),
                  ),
                  itemCount: items.length,
                  separatorBuilder: (_, __) => SizedBox(height: isSmall ? 12 : 14),
                  itemBuilder: (context, index) {
                    final meditation = items[index];
                    final bool locked = !isSubscribed && meditation.isPremium;
                    return _MeditationCard(
                      meditation: meditation,
                      locked: locked,
                      isSmall: isSmall,
                      onTap: () {
                        if (locked) {
                          context.go('/subscription');
                          return;
                        }

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Запуск медитации...'),
                          ),
                        );
                      },
                    );
                  },
                );
              }

              return const SizedBox.shrink();
            },
          );
        },
      ),
    );
  }
}

class _MeditationCard extends StatelessWidget {
  const _MeditationCard({
    required this.meditation,
    required this.locked,
    required this.isSmall,
    required this.onTap,
  });

  final MeditationEntity meditation;
  final bool locked;
  final bool isSmall;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final double radius = ZenPulseColors.glassRadius;
    final double cardHeight = isSmall ? 170 : 190;
    final double imageHeight = isSmall ? 104 : 120;

    return LayoutBuilder(
      builder: (context, constraints) {
        return GestureDetector(
          onTap: onTap,
          child: Opacity(
            opacity: locked ? 0.85 : 1.0,
            child: GlassContainer(
              padding: EdgeInsets.zero,
              borderRadius: radius,
              backgroundOpacity: locked ? 0.035 : 0.075,
              blurSigma: locked ? 10 : 12,
              child: SizedBox(
                height: cardHeight,
                child: Stack(
                  children: [
                    // Image area
                    ClipRRect(
                      borderRadius: BorderRadius.circular(radius),
                      child: SizedBox(
                        height: imageHeight,
                        width: double.infinity,
                        child: Image.asset(
                          meditation.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: Colors.black.withValues(alpha: 0.2),
                              alignment: Alignment.center,
                              child: const Icon(
                                Icons.self_improvement_rounded,
                                color: Colors.white,
                              ),
                            );
                          },
                        ),
                      ),
                    ),

                    // Lock overlay and dim
                    if (locked)
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.62),
                          ),
                        ),
                      ),
                    if (locked)
                      const Center(
                        child: Icon(
                          Icons.lock_rounded,
                          size: 48,
                          color: ZenPulseColors.accent,
                        ),
                      ),

                    // Content strip (time + title)
                    Positioned(
                      left: isSmall ? 14 : 16,
                      right: isSmall ? 14 : 16,
                      bottom: isSmall ? 12 : 14,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            meditation.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.white.withValues(
                                alpha: locked ? 0.45 : 0.92,
                              ),
                              fontWeight: FontWeight.w800,
                              fontSize: isSmall ? 14 : 16,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${meditation.durationMinutes} min',
                            style: TextStyle(
                              color: Colors.white.withValues(
                                alpha: locked ? 0.4 : 0.8,
                              ),
                              fontWeight: FontWeight.w700,
                              fontSize: isSmall ? 12.5 : 13.5,
                              letterSpacing: 0.1,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Small glass sheen at top
                    Positioned(
                      left: 0,
                      right: 0,
                      top: 0,
                      height: imageHeight * 0.65,
                      child: IgnorePointer(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.white.withValues(alpha: 0.06),
                                Colors.transparent,
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

