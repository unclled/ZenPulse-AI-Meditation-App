import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:zenpulse/core/theme.dart';

/// Кнопка с эффектом матового стекла и "свечением" вокруг рамки.
///
/// Требования:
/// - `BackdropFilter` + `ImageFilter.blur`
/// - скругление `24dp`
/// - фон glass с оттенком пастельного зелёного (opacity ~0.15-0.2)
/// - яркая светящаяся рамка через `BoxShadow` с цветом `#A8E6CF`
/// - белый/светло-зелёный текст
/// - адаптация размеров через `LayoutBuilder` + `MediaQuery`
class GlassButton extends StatelessWidget {
  const GlassButton({
    required this.label,
    required this.onPressed,
    super.key,
    this.borderRadius = ZenPulseColors.glassRadius,
    this.padding,
    this.textColor,
    this.enabledBackgroundOpacity = 0.18,
    this.disabledBackgroundOpacity = 0.10,
  });

  final String label;
  final VoidCallback? onPressed;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final Color? textColor;
  final double enabledBackgroundOpacity;
  final double disabledBackgroundOpacity;

  bool get _isEnabled => onPressed != null;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double textScale = MediaQuery.textScalerOf(context).scale(1.0);
        final bool isSmall = constraints.maxWidth < 360;

        final double buttonHeight = isSmall ? 46 : 50;
        final double glowBlur = isSmall ? 22 : 28;
        final double contentFontSize = (isSmall ? 14 : 16) * textScale.clamp(0.9, 1.2);

        final EdgeInsetsGeometry resolvedPadding = padding ??
            EdgeInsets.symmetric(
              horizontal: isSmall ? 14 : 18,
              vertical: isSmall ? 12 : 13,
            );

        final Color resolvedTextColor =
            textColor ?? ZenPulseColors.accent.withValues(alpha: 0.95);

        final double bgOpacity =
            _isEnabled ? enabledBackgroundOpacity : disabledBackgroundOpacity;

        final double glowAlpha = _isEnabled ? 0.55 : 0.25;
        final Color glowColor = ZenPulseColors.accent.withValues(alpha: glowAlpha);
        final Color secondaryGlowColor = ZenPulseColors.accent.withValues(
          alpha: glowAlpha * 0.25,
        );

        final double disabledFactor = _isEnabled ? 1.0 : 0.65;

        final double effectiveFontSize =
            (contentFontSize * disabledFactor).clamp(12, 18);

        final BorderRadius radius = BorderRadius.circular(borderRadius);

        final double width = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : 280;

        return SizedBox(
          width: width,
          height: buttonHeight,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: _isEnabled ? onPressed : null,
              borderRadius: radius,
              child: ClipRRect(
                borderRadius: radius,
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: isSmall ? 10 : 12, sigmaY: isSmall ? 10 : 12),
                  child: Container(
                    padding: resolvedPadding,
                    decoration: BoxDecoration(
                      color: ZenPulseColors.accent.withValues(alpha: bgOpacity),
                      borderRadius: radius,
                      border: Border.all(
                        color: ZenPulseColors.accent.withValues(
                          alpha: _isEnabled ? 0.75 : 0.35,
                        ),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: glowColor,
                          blurRadius: glowBlur,
                          spreadRadius: 1,
                        ),
                        BoxShadow(
                          color: secondaryGlowColor,
                          blurRadius: glowBlur * 0.6,
                          spreadRadius: 0,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: effectiveFontSize,
                          fontWeight: FontWeight.w700,
                          color: resolvedTextColor.withValues(
                            alpha: _isEnabled ? 0.98 : 0.75,
                          ),
                          height: 1.0,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

