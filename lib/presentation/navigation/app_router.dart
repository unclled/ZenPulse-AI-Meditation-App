import 'package:go_router/go_router.dart';
import 'package:zenpulse/presentation/screen/home_screen.dart';
import 'package:zenpulse/presentation/screen/moods_screen.dart';
import 'package:zenpulse/presentation/screen/subscription_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/subscription',
        builder: (context, state) => const SubscriptionScreen(),
      ),
      GoRoute(
        path: '/moods',
        builder: (context, state) => const MoodsScreen(),
      ),
    ],
  );
}

