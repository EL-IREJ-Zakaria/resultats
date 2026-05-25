import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// Lightweight shimmer placeholder using only gradients and flutter_animate.
class ShimmerLoading extends StatelessWidget {
  final double height;
  final double radius;

  const ShimmerLoading({
    super.key,
    required this.height,
    this.radius = 24,
  });

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;
    final base = b == Brightness.dark ? const Color(0xFF0E1B3B) : const Color(0xFFE9EDF6);

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox(
        height: height,
        child: Stack(
          children: [
            DecoratedBox(decoration: BoxDecoration(color: base), child: const SizedBox.expand()),
            Positioned.fill(
              child: FractionallySizedBox(
                widthFactor: 0.35,
                alignment: Alignment.centerLeft,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.transparent,
                        Colors.white.withValues(alpha: b == Brightness.dark ? 0.10 : 0.55),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              )
                  .animate(onPlay: (c) => c.repeat())
                  .moveX(begin: -240, end: 520, duration: 1.2.seconds, curve: Curves.linear),
            ),
          ],
        ),
      ),
    );
  }
}

