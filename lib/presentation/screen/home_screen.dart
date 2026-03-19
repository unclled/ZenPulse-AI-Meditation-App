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
    await showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        return Center(
          child: _MoodPickerDialog(),
        );
      },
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
          final double bottomScrollPadding =
              TelegramFloatingBottomNav.contentBottomPadding(context);

          return SingleChildScrollView(
            padding: EdgeInsets.only(
              left: pagePadding,
              right: pagePadding,
              top: isSmall ? 14 : 18,
              bottom: bottomScrollPadding,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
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
          );
        },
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

class _MoodPickerDialog extends StatefulWidget {
  const _MoodPickerDialog();

  @override
  State<_MoodPickerDialog> createState() => _MoodPickerDialogState();
}

class _MoodPickerDialogState extends State<_MoodPickerDialog> {
  String? _selectedEmoji;

  void _selectMood(BuildContext context, MoodEntity mood, String emoji) {
    final aiMoodBloc = context.read<AiMoodBloc>();
    final navigator = Navigator.of(context);
    setState(() => _selectedEmoji = emoji);

    Future<void>.delayed(const Duration(milliseconds: 260)).then((_) {
      if (!mounted) return;
      aiMoodBloc.add(GenerateAffirmation(mood));
      navigator.pop();
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isSmall = MediaQuery.sizeOf(context).width < 420;
    final double tileSize = isSmall ? 72 : 80;

    final List<MoodEntity> moods = [
      MoodEntity(id: 'm1', emoji: '😌', label: 'Спокойствие', affirmation: ''),
      MoodEntity(id: 'm2', emoji: '😤', label: 'Стресс', affirmation: ''),
      MoodEntity(id: 'm3', emoji: '😔', label: 'Грусть', affirmation: ''),
    ];

    return GlassContainer(
      padding: EdgeInsets.symmetric(
        horizontal: isSmall ? 16 : 20,
        vertical: isSmall ? 16 : 18,
      ),
      backgroundOpacity: 0.13,
      borderRadius: ZenPulseColors.glassRadius,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Выберите настроение',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.92),
              fontSize: isSmall ? 16 : 18,
              fontWeight: FontWeight.w900,
            ),
          ),
          SizedBox(height: isSmall ? 12 : 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: moods
                .map((m) => _MoodEmojiTile(
                      emoji: m.emoji,
                      selected: _selectedEmoji == m.emoji,
                      tileSize: tileSize,
                      onTap: () => _selectMood(context, m, m.emoji),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _MoodEmojiTile extends StatelessWidget {
  const _MoodEmojiTile({
    required this.emoji,
    required this.selected,
    required this.tileSize,
    required this.onTap,
  });

  final String emoji;
  final bool selected;
  final double tileSize;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bool isSmall = MediaQuery.sizeOf(context).width < 420;
    // +20-30% к размеру emoji относительно предыдущих значений.
    final double emojiFontSize = isSmall ? 42 : 48;

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: tileSize,
        child: AspectRatio(
          aspectRatio: 1,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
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
              child: Center(
                child: Text(
                  emoji,
                  style: TextStyle(
                    fontSize: emojiFontSize,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    height: 1.0,
                  ),
                  textAlign: TextAlign.center,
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
    return BlocBuilder<SubscriptionBloc, SubscriptionState>(
      builder: (context, subscriptionState) {
        final bool isSubscribed = subscriptionState is SubscriptionSubscribed &&
            subscriptionState.isSubscribed;

        return BlocBuilder<MeditationsBloc, MeditationsState>(
          builder: (context, meditationsState) {
            if (meditationsState is MeditationsLoading) {
              return const Center(child: Padding(
                padding: EdgeInsets.all(20.0),
                child: CircularProgressIndicator(),
              ));
            }
            if (meditationsState is MeditationsError) {
              return Center(child: Text(meditationsState.message));
            }
            if (meditationsState is MeditationsLoaded) {
              final items = meditationsState.meditations;

              return LayoutBuilder(
                builder: (context, constraints) {
                  final double screenWidth = MediaQuery.of(context).size.width;
                  // Получаем коэффициент масштабирования текста
                  final textScaler = MediaQuery.textScalerOf(context);
                  final double fontScale = textScaler.scale(1.0);

                  // Если шрифт увеличен более чем на 30% или экран очень узкий,
                  // переходим на 1 колонку, чтобы избежать overflow
                  int crossAxisCount = (screenWidth > 600) ? 2 : 2;
                  if (fontScale > 1.3 || screenWidth < 340) {
                    crossAxisCount = 1;
                  }

                  final double spacing = isSmall ? 12 : 14;
                  final double totalCrossAxisSpacing = spacing * (crossAxisCount - 1);
                  final double childWidth = (constraints.maxWidth - totalCrossAxisSpacing) / crossAxisCount;

                  // --- Расчет динамической высоты ---
                  final double imageHeight = isSmall ? 120 : 140; // Чуть уменьшили базу для запаса
                  final double verticalPadding = isSmall ? 14 : 16;

                  // Базовые размеры шрифтов
                  final double titleFontSize = isSmall ? 14 : 16;
                  final double durationFontSize = isSmall ? 12.5 : 13.5;

                  // Вычисляем высоту текста с учетом масштабирования
                  // (FontSize * LineHeight * MaxLines)
                  final double scaledTextHeight =
                      (textScaler.scale(titleFontSize) * 1.3 * 2) + // 2 строки заголовка
                          10 + // отступ
                          (textScaler.scale(durationFontSize) * 1.3); // 1 строка длительности

                  final double expectedHeight =
                      imageHeight +
                          (verticalPadding * 2) +
                          scaledTextHeight +
                          (isSmall ? 20 : 30); // Дополнительный "slack" (запас)

                  final double childAspectRatio = childWidth / expectedHeight;

                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: items.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: spacing,
                      mainAxisSpacing: spacing,
                      childAspectRatio: childAspectRatio,
                    ),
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

                          // Glass overlay toast without affecting the grid layout.
                          showDialog<void>(
                            context: context,
                            barrierDismissible: false,
                            builder: (dialogContext) {
                              final navigator = Navigator.of(
                                dialogContext,
                                rootNavigator: true,
                              );
                              Future<void>.delayed(const Duration(seconds: 2))
                                  .then((_) {
                                if (navigator.canPop()) {
                                  navigator.pop();
                                }
                              });
                              return const _LaunchMeditationOverlay();
                            },
                          );
                        },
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
    );
  }
}

class _LaunchMeditationOverlay extends StatelessWidget {
  const _LaunchMeditationOverlay();

  @override
  Widget build(BuildContext context) {
    final bool isSmall = MediaQuery.sizeOf(context).width < 420;

    return Center(
      child: GlassContainer(
        backgroundOpacity: 0.11,
        borderRadius: 18,
        padding: EdgeInsets.symmetric(
          horizontal: isSmall ? 16 : 20,
          vertical: isSmall ? 12 : 14,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(
              height: 18,
              width: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            const SizedBox(width: 12),
            Flexible(
              child: Text(
                'Запуск медитации...',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.92),
                  fontSize: isSmall ? 14 : 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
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

    // +20-30% к высоте картинки, чтобы карточки выглядели более акцентно.
    final double imageHeight = isSmall ? 132 : 150;
    final double horizontalPadding = isSmall ? 14 : 16;
    final double verticalPadding = isSmall ? 14 : 16;

    return GestureDetector(
      onTap: onTap,
      child: Opacity(
        opacity: locked ? 0.85 : 1.0,
        child: GlassContainer(
          padding: EdgeInsets.zero,
          borderRadius: radius,
          backgroundOpacity: locked ? 0.035 : 0.075,
          blurSigma: locked ? 10 : 12,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(radius),
                child: SizedBox(
                  height: imageHeight,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        meditation.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.black.withValues(alpha: 0.2),
                            alignment: Alignment.center,
                            child: const Icon(
                              size: 82,
                              Icons.self_improvement_rounded,
                              color: Colors.white,
                            ),
                          );
                        },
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
                        Center(
                          child: Icon(
                            Icons.lock_rounded,
                            size: isSmall ? 48 : 52,
                            color: ZenPulseColors.accent,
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

              Padding(
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  verticalPadding,
                  horizontalPadding,
                  verticalPadding - 2,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      meditation.title,
                      maxLines: 2,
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
            ],
          ),
        ),
      ),
    );
  }
}

