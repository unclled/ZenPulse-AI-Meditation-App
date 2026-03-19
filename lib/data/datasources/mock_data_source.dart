import 'package:zenpulse/data/model/MeditationModel.dart';
import 'package:zenpulse/data/model/MoodModel.dart';
import 'package:zenpulse/data/model/SubscriptionPlanModel.dart';

class MockDataSource {
  // Моковые медитации (4 шт: 2 free, 2 premium)
  final List<MeditationModel> _mockMeditations = const [
    MeditationModel(
      id: '1',
      title: 'Утреннее пробуждение',
      durationMinutes: 10,
      imageUrl: 'assets/images/morning.png',
      isPremium: false,
    ),
    MeditationModel(
      id: '2',
      title: 'Фокус и продуктивность',
      durationMinutes: 15,
      imageUrl: 'assets/images/focus.png',
      isPremium: false,
    ),
    MeditationModel(
      id: '3',
      title: 'Глубокий сон',
      durationMinutes: 30,
      imageUrl: 'assets/images/sleep.png',
      isPremium: true,
    ),
    MeditationModel(
      id: '4',
      title: 'Снятие тревожности',
      durationMinutes: 20,
      imageUrl: 'assets/images/anxiety.png',
      isPremium: true,
    ),
  ];

  // Моковые тарифы подписки (2 шт)
  final List<SubscriptionPlanModel> _mockPlans = const[
    SubscriptionPlanModel(
      id: 'm1',
      title: 'Месячный',
      price: 4.99,
      period: 'month',
      isBestValue: false,
      benefits:[
        'Все медитации',
        'Без рекламы',
        'Офлайн доступ',
      ],
    ),
    SubscriptionPlanModel(
      id: 'y1',
      title: 'Годовой',
      price: 29.99,
      period: 'year',
      isBestValue: true,
      benefits:[
        'Всё из тарифа на месяц',
        'Выгода 50%', // Явный акцент на экономии - триггер к покупке
        'Приоритетная поддержка',
      ],
    ),
  ];

  // Моковые ответы "AI" (по эмодзи настроения)
  final Map<String, String> _mockAffirmations = const {
    '😌': 'Твоя гармония — твоя сила. Сохраняй этот светлый настрой на весь день.',
    '😤': 'Вдохни глубоко. Выдохни напряжение. Ты больше, чем твои текущие проблемы.',
    '😔': 'Каждая туча уходит, уступая место солнцу. Дай себе время и обними свои чувства.',
  };

  Future<List<MeditationModel>> fetchMeditations() async {
    return _mockMeditations;
  }

  Future<List<SubscriptionPlanModel>> fetchSubscriptionPlans() async {
    return _mockPlans;
  }

  Future<List<MoodModel>> fetchMoods() async {
    return [
      MoodModel(
        id: '1',
        emoji: '😌',
        label: 'Спокойствие',
        affirmation: _mockAffirmations['😌'] ?? '',
      ),
      MoodModel(
        id: '2',
        emoji: '😤',
        label: 'Стресс',
        affirmation: _mockAffirmations['😤'] ?? '',
      ),
      MoodModel(
        id: '3',
        emoji: '😔',
        label: 'Грусть',
        affirmation: _mockAffirmations['😔'] ?? '',
      ),
    ];
  }
}