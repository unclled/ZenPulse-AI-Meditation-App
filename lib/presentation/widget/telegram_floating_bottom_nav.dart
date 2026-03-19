import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:zenpulse/core/theme.dart';

class TelegramFloatingBottomNavItem {
  const TelegramFloatingBottomNavItem({
    required this.route,
    required this.icon,
  });

  final String route;
  final IconData icon;
}

class TelegramFloatingBottomNav extends StatelessWidget {
  const TelegramFloatingBottomNav({
    super.key,
    required this.currentRoute,
    required this.items,
    required this.onNavigate,
  });

  final String currentRoute;
  final List<TelegramFloatingBottomNavItem> items;
  final ValueChanged<String> onNavigate;

  static const double floatingNavHeight = 64.0;
  static const double floatingNavHorizontalPadding = 32.0;
  static const double floatingNavBottomSpacing = 24.0;
  static const double floatingNavBorderRadius = 100.0;

  /// Отступ снизу контенту, чтобы он полностью скроллился под floating bar.
  static double contentBottomPadding(BuildContext context) {
    return floatingNavHeight +
        floatingNavBottomSpacing +
        MediaQuery.viewPaddingOf(context).bottom;
  }

  /// Сколько нужно поднять fixed-кнопки, чтобы они не перекрывались навигацией.
  static double overlayBottomOffset(BuildContext context) {
    return contentBottomPadding(context);
  }

  bool _isActive(String route) {
    return currentRoute == route;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(
          left: floatingNavHorizontalPadding,
          right: floatingNavHorizontalPadding,
          bottom: floatingNavBottomSpacing,
        ),
        child: ClipRRect(
          borderRadius:
              BorderRadius.circular(floatingNavBorderRadius), // pill
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
            child: Container(
              height: floatingNavHeight,
              decoration: BoxDecoration(
                color: ZenPulseColors.background.withOpacity(0.4),
                borderRadius:
                    BorderRadius.circular(floatingNavBorderRadius),
                border: Border.all(
                  color: Colors.white.withOpacity(0.1),
                  width: 1,
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: items.map((item) {
                  final bool active = _isActive(item.route);
                  final Color iconColor = active
                      ? ZenPulseColors.accent.withOpacity(1.0)
                      : Colors.white.withOpacity(0.55);

                  final Widget icon = Icon(
                    item.icon,
                    size: active ? 26 : 24,
                    color: iconColor,
                    shadows: active
                        ? [
                            Shadow(
                              color: ZenPulseColors.accent.withOpacity(0.45),
                              blurRadius: 16,
                            ),
                          ]
                        : null,
                  );

                  return SizedBox(
                    width: 56,
                    child: Center(
                      child: InkWell(
                        onTap: () => onNavigate(item.route),
                        borderRadius:
                            BorderRadius.circular(floatingNavBorderRadius),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          curve: Curves.easeOutCubic,
                          width: active ? 46 : 44,
                          height: active ? 46 : 44,
                          decoration: BoxDecoration(
                            color: active
                                ? ZenPulseColors.accent.withOpacity(0.12)
                                : Colors.transparent,
                            borderRadius:
                                BorderRadius.circular(100),
                          ),
                          child: icon,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

