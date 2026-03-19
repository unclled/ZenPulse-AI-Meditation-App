import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zenpulse/data/datasources/mock_data_source.dart';
import 'package:zenpulse/data/repository/MeditationRepositoryImpl.dart';
import 'package:zenpulse/data/repository/MoodRepositoryImpl.dart';
import 'package:zenpulse/data/repository/SubscriptionPlanRepositoryImpl.dart';
import 'package:zenpulse/core/theme.dart';
import 'package:zenpulse/presentation/bloc/meditations/meditations_bloc.dart';
import 'package:zenpulse/presentation/bloc/moods/moods_bloc.dart';
import 'package:zenpulse/presentation/bloc/subscription_plans/subscription_plans_bloc.dart';
import 'package:zenpulse/presentation/bloc/ai_mood/ai_mood_bloc.dart';
import 'package:zenpulse/presentation/bloc/subscription/subscription_bloc.dart';
import 'package:zenpulse/presentation/navigation/app_router.dart';

void main() {
  final mockDataSource = MockDataSource();

  // Data -> Domain layer adapters (repos)
  final meditationRepository = MeditationRepositoryImpl(mockDataSource);
  final subscriptionPlanRepository =
      SubscriptionPlanRepositoryImpl(mockDataSource);
  final moodRepository = MoodRepositoryImpl(mockDataSource);

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => MeditationsBloc(
            repository: meditationRepository,
          )..add(const LoadMeditations()),
        ),
        BlocProvider(
          create: (_) => SubscriptionPlansBloc(
            repository: subscriptionPlanRepository,
          )..add(const LoadSubscriptionPlans()),
        ),
        BlocProvider(
          create: (_) => MoodsBloc(
            repository: moodRepository,
          )..add(const LoadMoods()),
        ),
        BlocProvider(
          create: (_) => AiMoodBloc(moodRepository: moodRepository),
        ),
        BlocProvider(
          create: (_) => SubscriptionBloc(),
        ),
      ],
      child: const ZenPulseApp(),
    ),
  );
}

class ZenPulseApp extends StatelessWidget {
  const ZenPulseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'ZenPulse',
      theme: ZenPulseTheme.darkTheme(),
      routerConfig: AppRouter.router,
    );
  }
}
