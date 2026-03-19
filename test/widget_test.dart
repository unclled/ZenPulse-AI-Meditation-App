// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zenpulse/data/datasources/mock_data_source.dart';
import 'package:zenpulse/data/repository/MeditationRepositoryImpl.dart';
import 'package:zenpulse/data/repository/MoodRepositoryImpl.dart';
import 'package:zenpulse/data/repository/SubscriptionPlanRepositoryImpl.dart';
import 'package:zenpulse/presentation/bloc/meditations/meditations_bloc.dart';
import 'package:zenpulse/presentation/bloc/moods/moods_bloc.dart';
import 'package:zenpulse/presentation/bloc/subscription_plans/subscription_plans_bloc.dart';

import 'package:zenpulse/main.dart';

void main() {
  testWidgets('ZenPulse app smoke test', (WidgetTester tester) async {
    final mockDataSource = MockDataSource();
    final meditationRepository =
        MeditationRepositoryImpl(mockDataSource);
    final subscriptionPlanRepository =
        SubscriptionPlanRepositoryImpl(mockDataSource);
    final moodRepository = MoodRepositoryImpl(mockDataSource);

    await tester.pumpWidget(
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
        ],
        child: const ZenPulseApp(),
      ),
    );

    // Allow initial bloc events to run.
    await tester.pumpAndSettle();

    expect(find.text('ZenPulse'), findsOneWidget);
  });
}
