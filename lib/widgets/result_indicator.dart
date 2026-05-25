import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import 'app_palette.dart';

/// Premium score indicator used on the result screen.
class ResultIndicator extends StatelessWidget {
  final double average; // 0..20

  const ResultIndicator({
    super.key,
    required this.average,
  });

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;
    final percent = (average / 20).clamp(0.0, 1.0);
    final accent = b == Brightness.dark ? AppPalette.glowBlue : AppPalette.royalBlue;
    final bg = Colors.white.withValues(alpha: b == Brightness.dark ? 0.12 : 0.26);

    return CircularPercentIndicator(
      radius: 76,
      lineWidth: 12,
      animation: false,
      circularStrokeCap: CircularStrokeCap.round,
      backgroundColor: bg,
      percent: percent,
      linearGradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [accent, AppPalette.orange],
      ),
      center: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            average.toStringAsFixed(2),
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: b == Brightness.dark ? AppPalette.white : AppPalette.deepNavy,
                ),
          ),
          Text(
            '/ 20',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: Colors.white.withValues(alpha: b == Brightness.dark ? 0.65 : 0.60),
                ),
          ),
        ],
      ),
    );
  }
}
