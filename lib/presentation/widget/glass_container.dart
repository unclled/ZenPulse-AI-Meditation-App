import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:zenpulse/core/theme.dart';

/// Контейнер с матовым стеклом (glassmorphism).
///
/// Требования:
/// - `BackdropFilter` + `ImageFilter.blur`
/// - скругление `24dp`
/// - полупрозрачный бело/серый слой (opacity 0.1)
/// - тонкая белая рамка (opacity 0.1)
class GlassContainer extends StatelessWidget {
  const GlassContainer({
    required this.child,
    super.key,
    this.width,
    this.height,
    this.padding,
    this.borderRadius = ZenPulseColors.glassRadius,
    this.blurSigma = 12,
    this.backgroundOpacity = 0.1,
    this.backgroundColor,
  });

  final Widget child;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final double borderRadius;
  final double blurSigma;
  final double backgroundOpacity;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Replacement for deprecated MediaQuery.textScaleFactor.
        final double textScale = MediaQuery.textScalerOf(context).scale(1);

        final bool isSmall = constraints.maxWidth < 360;
        final EdgeInsetsGeometry resolvedPadding = padding ??
            EdgeInsets.symmetric(
              horizontal: isSmall ? 14 : 18,
              vertical: isSmall ? 12 : 16,
            ).copyWith(
              left: isSmall ? 14 : 18,
              right: isSmall ? 14 : 18,
            );

        // Лёгкая подстройка под масштаб текста, чтобы контент не "вылезал".
        final double scaleSafe = textScale.clamp(0.9, 1.25);
        final double effectiveBlur = blurSigma * (isSmall ? 0.95 : 1.0);

        return ClipRRect(
          borderRadius: BorderRadius.circular(borderRadius),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: effectiveBlur, sigmaY: effectiveBlur),
            child: RepaintBoundary(
              child: Container(
                width: width,
                height: height,
                padding: resolvedPadding * scaleSafe,
                decoration: BoxDecoration(
                  color: (backgroundColor ?? Colors.white)
                      .withValues(alpha: backgroundOpacity),
                  borderRadius: BorderRadius.circular(borderRadius),
                  border: Border.all(
                    color: Colors.white.withValues(
                      alpha: ZenPulseColors.glassBorderOpacity,
                    ),
                    width: 1,
                  ),
                ),
                child: child,
              ),
            ),
          ),
        );
      },
    );
  }
}

