import 'package:go_router/go_router.dart';
import 'package:zenpulse/presentation/layout/main_layout_screen.dart';
import 'package:zenpulse/presentation/screen/home_screen.dart';
import 'package:zenpulse/presentation/screen/paywall_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          return MainLayoutScreen(
            location: state.uri.toString(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: '/subscription',
            builder: (context, state) => const PaywallScreen(),
          ),
        ],
      ),
    ],
  );
}

