import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'app_palette.dart';

/// A futuristic premium background with animated "orbs" and gradients.
class GradientBackground extends StatelessWidget {
  final Widget child;
  final bool safeArea;

  const GradientBackground({
    super.key,
    required this.child,
    this.safeArea = true,
  });

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;
    final media = MediaQuery.of(context);

    return Stack(
      children: [
        DecoratedBox(
          decoration: BoxDecoration(gradient: AppPalette.backgroundGradient(b)),
          child: const SizedBox.expand(),
        ),
        Positioned(
          left: -80,
          top: media.size.height * 0.12,
          child: _Orb(
            diameter: 210,
            colors: [
              AppPalette.royalBlue.withValues(alpha: b == Brightness.dark ? 0.35 : 0.25),
              Colors.transparent,
            ],
            drift: const Offset(0, 22),
          ),
        ),
        Positioned(
          right: -110,
          top: media.size.height * 0.06,
          child: _Orb(
            diameter: 260,
            colors: [
              AppPalette.orange.withValues(alpha: b == Brightness.dark ? 0.22 : 0.14),
              Colors.transparent,
            ],
            drift: const Offset(0, 18),
            delay: 220.ms,
          ),
        ),
        Positioned(
          right: -80,
          bottom: media.size.height * 0.08,
          child: _Orb(
            diameter: 280,
            colors: [
              AppPalette.glowBlue.withValues(alpha: b == Brightness.dark ? 0.18 : 0.12),
              Colors.transparent,
            ],
            drift: const Offset(0, -24),
            delay: 420.ms,
          ),
        ),
        SafeArea(
          top: safeArea,
          bottom: safeArea,
          child: child,
        ),
      ],
    );
  }
}

class _Orb extends StatelessWidget {
  final double diameter;
  final List<Color> colors;
  final Offset drift;
  final Duration delay;

  const _Orb({
    required this.diameter,
    required this.colors,
    required this.drift,
    this.delay = Duration.zero,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: diameter,
      height: diameter,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: colors),
      ),
    )
        .animate(delay: delay, onPlay: (c) => c.repeat(reverse: true))
        .move(duration: 4.seconds, begin: Offset.zero, end: drift, curve: Curves.easeInOut)
        .blurXY(begin: 22, end: 30, duration: 2.8.seconds)
        .fade(begin: 0.55, end: 1, duration: 1.2.seconds);
  }
}
