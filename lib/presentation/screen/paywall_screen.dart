import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zenpulse/core/theme.dart';
import 'package:zenpulse/domain/entities/SubscriptionPlanEntity.dart';
import 'package:zenpulse/presentation/bloc/subscription/subscription_bloc.dart';
import 'package:zenpulse/presentation/bloc/subscription_plans/subscription_plans_bloc.dart';
import 'package:zenpulse/presentation/widget/glass_button.dart';
import 'package:zenpulse/presentation/widget/glass_container.dart';
import 'package:zenpulse/presentation/widget/telegram_floating_bottom_nav.dart';

class PaywallScreen extends StatefulWidget {
  const PaywallScreen({super.key});

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  String? _selectedPlanId;
  bool _autoSelected = false;

  @override
  Widget build(BuildContext context) {
    return BlocListener<SubscriptionBloc, SubscriptionState>(
      listener: (context, state) {
        if (state is SubscriptionSubscribed && state.isSubscribed) {
          context.go('/');
        }
      },
      child: SafeArea(
        bottom: false, // allow body render under floating bottom nav
        child: LayoutBuilder(
          builder: (context, constraints) {
            final bool isSmall = constraints.maxWidth < 420;

            final double horizontalPadding = isSmall ? 16 : 24;
            final double bottomButtonHeight = isSmall ? 56 : 60;
            final double bottomNavOffset =
                TelegramFloatingBottomNav.overlayBottomOffset(context);
            final double bottomPaddingForScroll =
                bottomButtonHeight + 26 + bottomNavOffset;

            return Stack(
              children: [
                Positioned.fill(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.only(
                      left: horizontalPadding,
                      right: horizontalPadding,
                      top: isSmall ? 18 : 24,
                      bottom: bottomPaddingForScroll,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                          Text(
                            'С подпиской Premium',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: (isSmall ? 30 : 40) *
                                  MediaQuery.textScalerOf(context).scale(1.0),
                              height: 1.08,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 0.2,
                            ),
                          ),
                          SizedBox(height: isSmall ? 14 : 18),

                          _AdvantagesList(isSmall: isSmall),
                          SizedBox(height: isSmall ? 22 : 28),
                          SizedBox(height: isSmall ? 6 : 8),

                          Text(
                            'Наши тарифы',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.9),
                              fontSize: isSmall ? 18 : 21,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: isSmall ? 12 : 16),

                          BlocBuilder<SubscriptionPlansBloc,
                              SubscriptionPlansState>(
                            builder: (context, state) {
                              if (state is SubscriptionPlansLoading) {
                                return SizedBox(
                                  height: 220,
                                  child: const Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                );
                              }

                              if (state is SubscriptionPlansError) {
                                return SizedBox(
                                  height: 220,
                                  child: Center(
                                    child: Text(
                                      state.message,
                                      style: const TextStyle(color: Colors.white),
                                    ),
                                  ),
                                );
                              }

                              if (state is SubscriptionPlansLoaded) {
                                final List<SubscriptionPlanEntity> plans =
                                    state.plans.take(2).toList();

                                if (_selectedPlanId == null && !_autoSelected) {
                                  WidgetsBinding.instance
                                      .addPostFrameCallback((_) {
                                    if (!mounted) return;
                                    setState(() {
                                      _selectedPlanId = plans.isEmpty
                                          ? null
                                          : (plans
                                                  .firstWhere(
                                                    (p) => p.isBestValue,
                                                    orElse: () => plans.first,
                                                  )
                                                  .id);
                                      _autoSelected = true;
                                    });
                                  });
                                }

                                if (plans.length < 2) {
                                  return const SizedBox.shrink();
                                }

                                final SubscriptionPlanEntity first = plans[0];
                                final SubscriptionPlanEntity second = plans[1];

                                return LayoutBuilder(
                                  builder: (context, cardConstraints) {
                                    final bool narrow =
                                        cardConstraints.maxWidth < 420;
                                    return narrow
                                        ? Column(
                                            children: [
                                              _TariffCard(
                                                plan: first,
                                                isBestValue: first.isBestValue,
                                                isSelected:
                                                    _selectedPlanId == first.id,
                                                onTap: () => setState(() {
                                                  _selectedPlanId = first.id;
                                                }),
                                              ),
                                              SizedBox(height: 14),
                                              _TariffCard(
                                                plan: second,
                                                isBestValue: second.isBestValue,
                                                isSelected:
                                                    _selectedPlanId == second.id,
                                                onTap: () => setState(() {
                                                  _selectedPlanId = second.id;
                                                }),
                                              ),
                                            ],
                                          )
                                        : Row(
                                            children: [
                                              Expanded(
                                                child: _TariffCard(
                                                  plan: first,
                                                  isBestValue: first.isBestValue,
                                                  isSelected:
                                                      _selectedPlanId == first.id,
                                                  onTap: () => setState(() {
                                                    _selectedPlanId = first.id;
                                                  }),
                                                ),
                                              ),
                                              const SizedBox(width: 14),
                                              Expanded(
                                                child: _TariffCard(
                                                  plan: second,
                                                  isBestValue: second.isBestValue,
                                                  isSelected:
                                                      _selectedPlanId == second.id,
                                                  onTap: () => setState(() {
                                                    _selectedPlanId = second.id;
                                                  }),
                                                ),
                                              ),
                                            ],
                                          );
                                  },
                                );
                              }

                              return const SizedBox.shrink();
                            },
                          ),

                          SizedBox(height: isSmall ? 22 : 28),

                          Text(
                            'Безопасная оплата. Отменить можно в любой момент.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.65),
                              fontSize: isSmall ? 13 : 14,
                              height: 1.35,
                            ),
                          ),
                          SizedBox(height: isSmall ? 10 : 18),
                        ],
                      ),
                    ),
                  ),

                // Фиксированная кнопка внизу.
                Positioned(
                  left: horizontalPadding,
                  right: horizontalPadding,
                  bottom: bottomNavOffset,
                  child: SizedBox(
                    height: bottomButtonHeight,
                    child: BlocBuilder<SubscriptionBloc, SubscriptionState>(
                      builder: (context, state) {
                        final bool isLoading = state is SubscriptionLoading;

                        return GlassButton(
                          label: 'Попробовать бесплатно',
                          onPressed: isLoading
                              ? null
                              : () {
                                  context
                                      .read<SubscriptionBloc>()
                                      .add(const PurchaseSubscription());
                                },
                        );
                      },
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _AdvantagesList extends StatelessWidget {
  const _AdvantagesList({required this.isSmall});

  final bool isSmall;

  @override
  Widget build(BuildContext context) {
    final double iconSize = isSmall ? 20 : 22;
    final double fontSize = isSmall ? 16 : 19;
    final Color iconColor = ZenPulseColors.accent.withValues(alpha: 0.95);

    const List<String> items = [
      'Медитации без рекламы',
      'Офлайн доступ',
      'Приоритетная поддержка',
    ];

    const List<IconData> icons = [
      Icons.volume_off,
      Icons.offline_bolt,
      Icons.support_agent,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(items.length, (index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: isSmall ? 6 : 7),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icons[index], size: iconSize, color: iconColor),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  items[index],
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.92),
                    fontSize: fontSize,
                    height: 1.35,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class _TariffCard extends StatelessWidget {
  const _TariffCard({
    required this.plan,
    required this.isBestValue,
    required this.isSelected,
    required this.onTap,
  });

  final SubscriptionPlanEntity plan;
  final bool isBestValue;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // Для выделения выбранного тарифа (и на обычной карточке).
    final double scale = isSelected ? 1.015 : 1.0;

    final Widget content = isBestValue
        ? _BestValueTariffGlassCard(
            plan: plan,
          )
        : GlassContainer(
            padding: const EdgeInsets.all(18),
            backgroundOpacity: isSelected ? 0.13 : 0.10,
            borderRadius: ZenPulseColors.glassRadius,
            child: _TariffCardInner(
              plan: plan,
              isBestValue: isBestValue,
            ),
          );

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedScale(
        duration: const Duration(milliseconds: 220),
        scale: scale,
        curve: Curves.easeOutCubic,
        child: DecoratedBox(
          decoration: BoxDecoration(
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: ZenPulseColors.accent
                          .withValues(alpha: isBestValue ? 0.45 : 0.25),
                      blurRadius: isBestValue ? 34 : 22,
                      spreadRadius: 1,
                    ),
                  ]
                : [],
          ),
          child: Material(
            type: MaterialType.transparency,
            child: content,
          ),
        ),
      ),
    );
  }
}

class _BestValueTariffGlassCard extends StatefulWidget {
  const _BestValueTariffGlassCard({required this.plan});

  final SubscriptionPlanEntity plan;

  @override
  State<_BestValueTariffGlassCard> createState() =>
      _BestValueTariffGlassCardState();
}

class _BestValueTariffGlassCardState
    extends State<_BestValueTariffGlassCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double radius = ZenPulseColors.glassRadius;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        // Анимируем градиент для эффекта "пылающей рамки".
        final double t = _controller.value;
        final Alignment begin = Alignment(-1.0 + 2.0 * t, -0.3);
        final Alignment end = Alignment(1.0 - 2.0 * t, 1.3);

        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            gradient: LinearGradient(
              begin: begin,
              end: end,
              colors: [
                ZenPulseColors.accent.withValues(alpha: 0.10),
                ZenPulseColors.accent.withValues(alpha: 0.85),
                Colors.white.withValues(alpha: 0.35),
                ZenPulseColors.accent.withValues(alpha: 0.90),
              ],
              stops: const [0.0, 0.35, 0.6, 1.0],
            ),
            boxShadow: [
              BoxShadow(
                color: ZenPulseColors.accent.withValues(alpha: 0.45),
                blurRadius: 38,
                spreadRadius: 2,
              ),
              BoxShadow(
                color: Colors.white.withValues(alpha: 0.12),
                blurRadius: 18,
                spreadRadius: 1,
              ),
            ],
          ),
          padding: const EdgeInsets.all(2.5), // "толщина" градиентной рамки
          child: GlassContainer(
            // Тёмный матовый слой внутри карточки, чтобы белый текст
            // оставался контрастным на фоне яркого "пылающего" бордера.
            backgroundColor: ZenPulseColors.background,
            backgroundOpacity: 0.82,
            borderRadius: radius,
            padding: const EdgeInsets.all(18),
            blurSigma: 13,
            child: _TariffCardInner(
              plan: widget.plan,
              isBestValue: true,
            ),
          ),
        );
      },
    );
  }
}

class _TariffCardInner extends StatelessWidget {
  const _TariffCardInner({
    required this.plan,
    required this.isBestValue,
  });

  final SubscriptionPlanEntity plan;
  final bool isBestValue;

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final bool isSmall = mq.size.shortestSide < 380;
    final double titleFontSize = isSmall ? 23 : 26;
    final double benefitFontSize = isSmall ? 13.5 : 14.5;

    final String suffix =
        plan.period == 'year' ? '/year' : plan.period == 'month' ? '/month' : '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          plan.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: titleFontSize,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            letterSpacing: 0.2,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          '${plan.price.toStringAsFixed(2)} USD$suffix',
          style: TextStyle(
            color: ZenPulseColors.accent.withValues(alpha: 0.95),
            fontWeight: FontWeight.w700,
            fontSize: isSmall ? 14.5 : 15.5,
          ),
        ),
        const SizedBox(height: 14),

        ...plan.benefits.take(3).map((benefit) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.check_circle,
                  size: isSmall ? 18 : 19,
                  color: isBestValue
                      ? ZenPulseColors.accent.withValues(alpha: 0.95)
                      : Colors.white.withValues(alpha: 0.85),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    benefit,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.92),
                      fontSize: benefitFontSize,
                      height: 1.2,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                )
              ],
            ),
          );
        }),
      ],
    );
  }
}

