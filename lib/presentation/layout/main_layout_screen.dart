import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:zenpulse/core/theme.dart';
import 'package:zenpulse/presentation/widget/telegram_floating_bottom_nav.dart';

class MainLayoutScreen extends StatelessWidget {
  const MainLayoutScreen({
    super.key,
    required this.child,
    required this.location,
  });

  final Widget child;
  final String location;

  @override
  Widget build(BuildContext context) {
    final items = const [
      TelegramFloatingBottomNavItem(
        route: '/',
        icon: Icons.home_rounded,
      ),
      TelegramFloatingBottomNavItem(
        route: '/moods',
        icon: Icons.mood_rounded,
      ),
      TelegramFloatingBottomNavItem(
        route: '/subscription',
        icon: Icons.workspace_premium_rounded,
      ),
    ];

    return Scaffold(
      extendBody: true,
      backgroundColor: ZenPulseColors.background,
      body: child,
      bottomNavigationBar: TelegramFloatingBottomNav(
        currentRoute: location,
        items: items,
        onNavigate: (route) {
          if (route == location) return;
          // using GoRouter to keep navigation consistent.
          GoRouter.of(context).go(route);
        },
      ),
    );
  }
}

