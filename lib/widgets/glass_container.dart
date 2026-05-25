import 'package:flutter/material.dart';
import 'package:glassmorphism/glassmorphism.dart';

import 'app_palette.dart';

/// Glassmorphism container with gradients tuned to the app palette.
class GlassContainer extends StatelessWidget {
  final Widget child;
  final double borderRadius;
  final double blur;
  final double border;
  final EdgeInsets padding;
  final double? height;
  final double? width;

  const GlassContainer({
    super.key,
    required this.child,
    this.borderRadius = 26,
    this.blur = 18,
    this.border = 1.2,
    this.padding = const EdgeInsets.all(16),
    this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;
    final fallback = ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: AppPalette.glassGradient(b),
          border: Border.all(
            color: (b == Brightness.dark ? AppPalette.glowBlue : AppPalette.royalBlue).withValues(alpha: 0.18),
            width: border,
          ),
          borderRadius: BorderRadius.circular(borderRadius),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: b == Brightness.dark ? 0.28 : 0.10),
              blurRadius: 18,
              offset: const Offset(0, 14),
            ),
          ],
        ),
        child: Padding(padding: padding, child: child),
      ),
    );

    final fixedWidth = width;
    final fixedHeight = height;
    if (fixedWidth != null && fixedHeight != null) {
      return GlassmorphicContainer(
        width: fixedWidth,
        height: fixedHeight,
        borderRadius: borderRadius,
        blur: blur,
        alignment: Alignment.centerLeft,
        border: border,
        linearGradient: AppPalette.glassGradient(b),
        borderGradient: AppPalette.glassBorderGradient(b),
        child: Padding(padding: padding, child: child),
      );
    }

    // For flexible layouts, use a safe custom glass surface (no fixed size).
    return fallback;
  }
}
