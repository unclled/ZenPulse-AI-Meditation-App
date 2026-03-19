import 'package:flutter/material.dart';

/// ZenPulse "дорогая" тёмная тема с glassmorphism-акцентами.
///
/// Основные цвета:
/// - Фон: почти чёрный `#121212`
/// - Акцент: пастельный зелёный `#A8E6CF`
class ZenPulseColors {
  ZenPulseColors._();

  static const Color background = Color(0xFF121212);
  static const Color accent = Color(0xFFA8E6CF);

  // Glassmorphism presets
  static const double glassRadius = 24.0;
  static const double glassBorderOpacity = 0.1;
}

class ZenPulseTheme {
  ZenPulseTheme._();

  static ThemeData darkTheme() {
    final ColorScheme scheme = ColorScheme.fromSeed(
      seedColor: ZenPulseColors.accent,
      brightness: Brightness.dark,
      // Material 3 often generates nicer surfaces when using a seed,
      // but we still override the app-wide background.
    ).copyWith(
      primary: ZenPulseColors.accent,
      secondary: ZenPulseColors.accent.withValues(alpha: 0.8),
      surfaceTint: ZenPulseColors.accent.withValues(alpha: 0.15),
      surface: ZenPulseColors.background,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: ZenPulseColors.background,
      canvasColor: ZenPulseColors.background,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: Colors.white.withValues(alpha: 0.05),
        elevation: 0,
        surfaceTintColor: ZenPulseColors.accent.withValues(alpha: 0.15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ZenPulseColors.glassRadius),
        ),
      ),
      dividerColor: Colors.white.withValues(alpha: 0.08),
      iconTheme: IconThemeData(color: Colors.white.withValues(alpha: 0.9)),
      textTheme: const TextTheme(
        bodyMedium: TextStyle(color: Colors.white),
      ),
    );
  }
}

