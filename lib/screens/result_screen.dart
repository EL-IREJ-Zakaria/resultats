import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iconsax/iconsax.dart';
import 'package:lottie/lottie.dart';

import '../models/matiere.dart';
import '../widgets/animated_card.dart';
import '../widgets/app_palette.dart';
import '../widgets/custom_button.dart';
import '../widgets/gradient_background.dart';
import '../widgets/result_indicator.dart';

class ResultScreen extends StatefulWidget {
  final double average;
  final String mention;
  final List<Matiere> matieres;
  final String title;

  const ResultScreen({
    super.key,
    required this.average,
    required this.mention,
    required this.matieres,
    required this.title,
  });

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  bool _showConfetti = false;

  @override
  void initState() {
    super.initState();
    Future<void>.delayed(450.ms, () {
      if (!mounted) return;
      if (widget.average >= 14) {
        setState(() => _showConfetti = true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;
    final titleColor = b == Brightness.dark
        ? AppPalette.white
        : AppPalette.deepNavy;
    final subColor = Colors.white.withValues(
      alpha: b == Brightness.dark ? 0.72 : 0.72,
    );

    final scored = widget.matieres
        .where((m) => m.note != null)
        .toList(growable: false);
    final best = scored.isEmpty
        ? null
        : scored.reduce((a, c) => (c.note ?? 0) > (a.note ?? 0) ? c : a);
    final worst = scored.isEmpty
        ? null
        : scored.reduce((a, c) => (c.note ?? 0) < (a.note ?? 0) ? c : a);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          GradientBackground(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 26),
              physics: const BouncingScrollPhysics(),
              children: [
                Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: Icon(Iconsax.arrow_left_2, color: subColor),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            widget.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  color: titleColor,
                                  fontWeight: FontWeight.w900,
                                ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          onPressed: scored.isEmpty
                              ? null
                              : () => _openDetails(scored),
                          icon: Icon(
                            Iconsax.document_text,
                            color: scored.isEmpty
                                ? subColor.withValues(alpha: 0.35)
                                : subColor,
                          ),
                          tooltip: 'Détails',
                        ),
                      ],
                    )
                    .animate()
                    .fadeIn(duration: 420.ms)
                    .slideY(
                      begin: 0.10,
                      end: 0,
                      duration: 520.ms,
                      curve: Curves.easeOutCubic,
                    ),
                const SizedBox(height: 10),
                Text(
                      _headline(widget.average),
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: titleColor,
                        fontWeight: FontWeight.w900,
                        height: 0.98,
                      ),
                    )
                    .animate(delay: 90.ms)
                    .fadeIn(duration: 420.ms)
                    .slideY(
                      begin: 0.10,
                      end: 0,
                      duration: 520.ms,
                      curve: Curves.easeOutCubic,
                    ),
                const SizedBox(height: 8),
                Text(
                  _message(widget.average),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: subColor,
                    fontWeight: FontWeight.w600,
                    height: 1.22,
                  ),
                ).animate(delay: 140.ms).fadeIn(duration: 420.ms),
                const SizedBox(height: 16),
                Hero(
                      tag: 'hero_score_card',
                      child: AnimatedCard(
                        radius: 34,
                        padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
                        child: TweenAnimationBuilder<double>(
                          tween: Tween(
                            begin: 0,
                            end: widget.average.clamp(0, 20).toDouble(),
                          ),
                          duration: const Duration(milliseconds: 1600),
                          curve: Curves.easeOutCubic,
                          builder: (context, value, _) {
                            return Row(
                              children: [
                                ResultIndicator(average: value),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Moyenne finale',
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelLarge
                                            ?.copyWith(
                                              color: subColor,
                                              fontWeight: FontWeight.w800,
                                            ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        value.toStringAsFixed(2),
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall
                                            ?.copyWith(
                                              color: titleColor,
                                              fontWeight: FontWeight.w900,
                                              height: 0.95,
                                            ),
                                      ),
                                      const SizedBox(height: 10),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            999,
                                          ),
                                          color: _mentionColor(widget.average)
                                              .withValues(
                                                alpha: b == Brightness.dark
                                                    ? 0.16
                                                    : 0.14,
                                              ),
                                          border: Border.all(
                                            color: _mentionColor(
                                              widget.average,
                                            ).withValues(alpha: 0.30),
                                          ),
                                        ),
                                        child: Text(
                                          widget.mention,
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelLarge
                                              ?.copyWith(
                                                color: titleColor,
                                                fontWeight: FontWeight.w900,
                                              ),
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      _MiniStats(average: widget.average),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    )
                    .animate()
                    .fadeIn(duration: 520.ms)
                    .slideY(
                      begin: 0.12,
                      end: 0,
                      duration: 560.ms,
                      curve: Curves.easeOutCubic,
                    ),
                const SizedBox(height: 14),
                if (scored.isEmpty)
                  AnimatedCard(
                    radius: 30,
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Icon(Iconsax.warning_2, color: titleColor),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Aucune matière saisie. Retourne en arrière et ajoute tes notes pour voir les statistiques.',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: subColor,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ).animate(delay: 120.ms).fadeIn(duration: 420.ms)
                else ...[
                  _StatsSection(
                        average: widget.average,
                        matieres: scored,
                        best: best,
                        worst: worst,
                      )
                      .animate(delay: 160.ms)
                      .fadeIn(duration: 520.ms)
                      .slideY(
                        begin: 0.12,
                        end: 0,
                        duration: 560.ms,
                        curve: Curves.easeOutCubic,
                      ),
                ],
                const SizedBox(height: 14),
                CustomButton(
                      label: 'Revenir',
                      icon: Iconsax.arrow_left_2,
                      onTap: () => Navigator.of(context).pop(),
                      accent: b == Brightness.dark
                          ? AppPalette.orange
                          : AppPalette.deepNavy,
                    )
                    .animate(delay: 240.ms)
                    .fadeIn(duration: 420.ms)
                    .slideY(
                      begin: 0.12,
                      end: 0,
                      duration: 520.ms,
                      curve: Curves.easeOutCubic,
                    ),
              ],
            ),
          ),
          if (_showConfetti)
            IgnorePointer(
              ignoring: true,
              child: Align(
                alignment: Alignment.topCenter,
                child: SizedBox(
                  height: 260,
                  child: Lottie.asset(
                    'assets/lottie/confetti_burst.json',
                    repeat: false,
                  ),
                ),
              ).animate().fadeIn(duration: 260.ms),
            ),
        ],
      ),
    );
  }

  void _openDetails(List<Matiere> scored) {
    final b = Theme.of(context).brightness;
    final titleColor = b == Brightness.dark
        ? AppPalette.white
        : AppPalette.deepNavy;
    final subColor = Colors.white.withValues(
      alpha: b == Brightness.dark ? 0.72 : 0.72,
    );

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child:
              ClipRRect(
                    borderRadius: BorderRadius.circular(32),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color:
                            (b == Brightness.dark
                                    ? AppPalette.darkSurface
                                    : AppPalette.white)
                                .withValues(alpha: 0.92),
                        border: Border.all(
                          color:
                              (b == Brightness.dark
                                      ? AppPalette.glowBlue
                                      : AppPalette.royalBlue)
                                  .withValues(alpha: 0.22),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(18, 14, 18, 18),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  'Détails',
                                  style: Theme.of(context).textTheme.titleLarge
                                      ?.copyWith(
                                        color: titleColor,
                                        fontWeight: FontWeight.w900,
                                      ),
                                ),
                                const Spacer(),
                                IconButton(
                                  onPressed: () => Navigator.of(context).pop(),
                                  icon: Icon(
                                    Iconsax.close_circle,
                                    color: subColor,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Flexible(
                              child: ListView.separated(
                                shrinkWrap: true,
                                physics: const BouncingScrollPhysics(),
                                itemCount: scored.length,
                                separatorBuilder: (context, index) =>
                                    const SizedBox(height: 10),
                                itemBuilder: (context, index) {
                                  final m = scored[index];
                                  return Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 12,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(22),
                                      color: Colors.white.withValues(
                                        alpha: b == Brightness.dark
                                            ? 0.06
                                            : 0.55,
                                      ),
                                      border: Border.all(
                                        color: Colors.white.withValues(
                                          alpha: b == Brightness.dark
                                              ? 0.14
                                              : 0.22,
                                        ),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            m.nom,
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleSmall
                                                ?.copyWith(
                                                  color: titleColor,
                                                  fontWeight: FontWeight.w800,
                                                ),
                                          ),
                                        ),
                                        Text(
                                          'Coef ${m.coefficient.toStringAsFixed(0)}',
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelLarge
                                              ?.copyWith(
                                                color: subColor,
                                                fontWeight: FontWeight.w800,
                                              ),
                                        ),
                                        const SizedBox(width: 10),
                                        Text(
                                          (m.note ?? 0).toStringAsFixed(2),
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelLarge
                                              ?.copyWith(
                                                color: titleColor,
                                                fontWeight: FontWeight.w900,
                                              ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .animate()
                  .fadeIn(duration: 220.ms)
                  .slideY(
                    begin: 0.25,
                    end: 0,
                    duration: 420.ms,
                    curve: Curves.easeOutCubic,
                  ),
        );
      },
    );
  }

  String _headline(double average) {
    if (average >= 16) {
      return 'Excellent Work';
    }
    if (average >= 14) {
      return 'Strong Result';
    }
    if (average >= 12) {
      return 'Solid Progress';
    }
    if (average >= 10) {
      return 'Keep Improving';
    }
    return 'Next Step';
  }

  String _message(double average) {
    if (average >= 16) {
      return 'Momentum is on your side. Stay consistent and aim even higher.';
    }
    if (average >= 14) {
      return 'Great balance. Small improvements can push you to the next mention.';
    }
    if (average >= 12) {
      return 'You are on track. Focus on the lowest subjects to level up quickly.';
    }
    if (average >= 10) {
      return 'You passed. Now target the next mention with smart practice.';
    }
    return 'Use the breakdown to identify gaps, then iterate. You can turn this around.';
  }

  Color _mentionColor(double average) {
    if (average >= 16) {
      return const Color(0xFF25D39A);
    }
    if (average >= 14) {
      return AppPalette.glowBlue;
    }
    if (average >= 12) {
      return AppPalette.orange;
    }
    if (average >= 10) {
      return const Color(0xFFFFC14A);
    }
    return const Color(0xFFFF5A7A);
  }
}

class _MiniStats extends StatelessWidget {
  final double average;

  const _MiniStats({required this.average});

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;
    final titleColor = b == Brightness.dark
        ? AppPalette.white
        : AppPalette.deepNavy;
    final subColor = Colors.white.withValues(
      alpha: b == Brightness.dark ? 0.72 : 0.72,
    );
    final pct = (average / 20).clamp(0.0, 1.0);
    final level = (pct * 100).round();

    return Row(
      children: [
        Icon(Iconsax.trend_up, size: 18, color: subColor),
        const SizedBox(width: 8),
        Text(
          'Progress',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: subColor,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: SizedBox(
              height: 8,
              child: Stack(
                children: [
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(
                        alpha: b == Brightness.dark ? 0.12 : 0.26,
                      ),
                    ),
                    child: const SizedBox.expand(),
                  ),
                  FractionallySizedBox(
                    widthFactor: pct,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            (b == Brightness.dark
                                ? AppPalette.glowBlue
                                : AppPalette.royalBlue),
                            AppPalette.orange,
                          ],
                        ),
                      ),
                      child: const SizedBox.expand(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          '$level%',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: titleColor,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }
}

class _StatsSection extends StatelessWidget {
  final double average;
  final List<Matiere> matieres;
  final Matiere? best;
  final Matiere? worst;

  const _StatsSection({
    required this.average,
    required this.matieres,
    required this.best,
    required this.worst,
  });

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;
    final subColor = Colors.white.withValues(
      alpha: b == Brightness.dark ? 0.72 : 0.72,
    );
    final titleColor = b == Brightness.dark
        ? AppPalette.white
        : AppPalette.deepNavy;

    final summary = _StatsSummary.from(
      average: average,
      matieres: matieres,
      best: best,
      worst: worst,
    );

    return AnimatedCard(
      radius: 30,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Statistiques',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: titleColor,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const Spacer(),
              Icon(Iconsax.chart_21, color: subColor),
            ],
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, constraints) {
              final tileWidth = (constraints.maxWidth - 10) / 2;
              return Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  SizedBox(
                    width: tileWidth,
                    child: _StatTile(
                      icon: Iconsax.book_1,
                      label: 'Matières',
                      value: '${summary.count}',
                      subtitle: summary.count == 0
                          ? null
                          : '${summary.passedCount}/${summary.count} ≥ 10',
                      accent: b == Brightness.dark
                          ? AppPalette.glowBlue
                          : AppPalette.royalBlue,
                    ),
                  ),
                  SizedBox(
                    width: tileWidth,
                    child: _StatTile(
                      icon: Iconsax.tick_circle,
                      label: 'Meilleure',
                      value: summary.bestNoteLabel,
                      subtitle: summary.bestName,
                      accent: AppPalette.orange,
                    ),
                  ),
                  SizedBox(
                    width: tileWidth,
                    child: _StatTile(
                      icon: Iconsax.warning_2,
                      label: 'À renforcer',
                      value: summary.worstNoteLabel,
                      subtitle: summary.worstName,
                      accent: const Color(0xFFFF5A7A),
                    ),
                  ),
                  SizedBox(
                    width: tileWidth,
                    child: _StatTile(
                      icon: Iconsax.activity,
                      label: 'Régularité',
                      value: summary.stabilityLabel,
                      subtitle: summary.stabilityDetail,
                      accent: const Color(0xFF25D39A),
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 14),
          _NotesBarChart(average: summary.average, matieres: matieres),
        ],
      ),
    );
  }
}

class _NotesBarChart extends StatelessWidget {
  final double average;
  final List<Matiere> matieres;

  const _NotesBarChart({required this.average, required this.matieres});

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;
    final subColor = Colors.white.withValues(
      alpha: b == Brightness.dark ? 0.72 : 0.72,
    );
    final titleColor = b == Brightness.dark
        ? AppPalette.white
        : AppPalette.deepNavy;
    final primary = b == Brightness.dark
        ? AppPalette.glowBlue
        : AppPalette.royalBlue;

    final notes = matieres
        .map((m) => (m.note ?? 0).clamp(0, 20).toDouble())
        .toList(growable: false);

    final skip = notes.length <= 6 ? 1 : (notes.length <= 10 ? 2 : 3);

    BarChartGroupData group(int x, double y) {
      final ok = y >= 12;
      final gradient = LinearGradient(
        begin: Alignment.bottomCenter,
        end: Alignment.topCenter,
        colors: [
          (ok ? AppPalette.orange : primary).withValues(alpha: 0.95),
          (ok ? AppPalette.glowBlue : AppPalette.orange).withValues(
            alpha: 0.85,
          ),
        ],
      );

      return BarChartGroupData(
        x: x,
        barRods: [
          BarChartRodData(
            toY: y,
            width: 12,
            gradient: gradient,
            borderRadius: BorderRadius.circular(8),
            backDrawRodData: BackgroundBarChartRodData(
              show: true,
              toY: 20,
              color: Colors.white.withValues(
                alpha: b == Brightness.dark ? 0.06 : 0.18,
              ),
            ),
          ),
        ],
      );
    }

    return SizedBox(
      height: 220,
      child: BarChart(
        BarChartData(
          minY: 0,
          maxY: 20,
          groupsSpace: 14,
          alignment: BarChartAlignment.spaceBetween,
          barGroups: [
            for (var i = 0; i < notes.length; i++) group(i, notes[i]),
          ],
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: 5,
            getDrawingHorizontalLine: (v) => FlLine(
              color: Colors.white.withValues(
                alpha: b == Brightness.dark ? 0.08 : 0.18,
              ),
              strokeWidth: 1,
            ),
          ),
          borderData: FlBorderData(show: false),
          extraLinesData: ExtraLinesData(
            horizontalLines: [
              HorizontalLine(
                y: 10,
                color: Colors.white.withValues(
                  alpha: b == Brightness.dark ? 0.10 : 0.20,
                ),
                strokeWidth: 1,
                dashArray: [6, 6],
                label: HorizontalLineLabel(
                  show: true,
                  alignment: Alignment.topRight,
                  padding: const EdgeInsets.only(right: 2, bottom: 2),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: subColor,
                    fontWeight: FontWeight.w800,
                  ),
                  labelResolver: (_) => '10',
                ),
              ),
              HorizontalLine(
                y: average.clamp(0, 20),
                color: AppPalette.orange.withValues(alpha: 0.65),
                strokeWidth: 2,
                dashArray: [10, 6],
                label: HorizontalLineLabel(
                  show: true,
                  alignment: Alignment.topRight,
                  padding: const EdgeInsets.only(right: 2, bottom: 2),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: titleColor,
                    fontWeight: FontWeight.w900,
                  ),
                  labelResolver: (_) => 'Moy. ${average.toStringAsFixed(1)}',
                ),
              ),
            ],
          ),
          titlesData: FlTitlesData(
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 5,
                reservedSize: 30,
                getTitlesWidget: (v, meta) => Text(
                  v.toInt().toString(),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: subColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 34,
                getTitlesWidget: (v, meta) {
                  final idx = v.toInt();
                  if (idx < 0 || idx >= matieres.length) {
                    return const SizedBox.shrink();
                  }
                  if (idx % skip != 0) {
                    return const SizedBox.shrink();
                  }
                  final label = _shortLabel(matieres[idx].nom);
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Transform.rotate(
                      angle: -0.35,
                      child: Text(
                        label,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: subColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          barTouchData: BarTouchData(
            handleBuiltInTouches: true,
            touchTooltipData: BarTouchTooltipData(
              tooltipRoundedRadius: 16,
              tooltipPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
              tooltipMargin: 10,
              fitInsideHorizontally: true,
              fitInsideVertically: true,
              getTooltipColor: (_) =>
                  (b == Brightness.dark
                          ? AppPalette.darkSurface
                          : AppPalette.white)
                      .withValues(alpha: 0.92),
              tooltipBorder: BorderSide(
                color: Colors.white.withValues(
                  alpha: b == Brightness.dark ? 0.10 : 0.22,
                ),
              ),
              getTooltipItem: (group, groupIndex, rod, rodIndex) {
                final idx = group.x.toInt();
                if (idx < 0 || idx >= matieres.length) {
                  return null;
                }
                final m = matieres[idx];
                final titleStyle =
                    Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: titleColor,
                      fontWeight: FontWeight.w900,
                    ) ??
                    TextStyle(
                      color: titleColor,
                      fontWeight: FontWeight.w900,
                      fontSize: 14,
                    );
                return BarTooltipItem(
                  '${m.nom}\n',
                  titleStyle,
                  children: [
                    TextSpan(
                      text: '${rod.toY.toStringAsFixed(2)}/20',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: subColor,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
        duration: const Duration(milliseconds: 900),
        curve: Curves.easeOutCubic,
      ),
    );
  }

  static String _shortLabel(String name) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return '-';

    final parts = trimmed.split(RegExp(r'\\s+'));
    final first = parts.first;
    if (first.length <= 4) return first;
    return first.substring(0, 4);
  }
}

class _StatTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String? subtitle;
  final Color accent;

  const _StatTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.subtitle,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;
    final titleColor = b == Brightness.dark
        ? AppPalette.white
        : AppPalette.deepNavy;
    final subColor = Colors.white.withValues(
      alpha: b == Brightness.dark ? 0.72 : 0.72,
    );

    final bg = Colors.white.withValues(
      alpha: b == Brightness.dark ? 0.06 : 0.55,
    );
    final border = Colors.white.withValues(
      alpha: b == Brightness.dark ? 0.14 : 0.22,
    );

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: bg,
        border: Border.all(color: border),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color:
                  (b == Brightness.dark
                          ? AppPalette.deepNavy
                          : AppPalette.white)
                      .withValues(alpha: b == Brightness.dark ? 0.18 : 0.75),
              border: Border.all(
                color: accent.withValues(
                  alpha: b == Brightness.dark ? 0.34 : 0.22,
                ),
              ),
              boxShadow: [
                BoxShadow(
                  color: accent.withValues(
                    alpha: b == Brightness.dark ? 0.16 : 0.08,
                  ),
                  blurRadius: 18,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Center(
              child: ShaderMask(
                blendMode: BlendMode.srcIn,
                shaderCallback: (rect) => LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    accent.withValues(alpha: 0.98),
                    AppPalette.orange.withValues(alpha: 0.88),
                  ],
                ).createShader(rect),
                child: Icon(icon, size: 20, color: Colors.white),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: subColor,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: titleColor,
                    fontWeight: FontWeight.w900,
                    height: 1.0,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: subColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatsSummary {
  final double average;
  final int count;
  final int passedCount;
  final double stdDev;
  final Matiere? best;
  final Matiere? worst;

  const _StatsSummary({
    required this.average,
    required this.count,
    required this.passedCount,
    required this.stdDev,
    required this.best,
    required this.worst,
  });

  factory _StatsSummary.from({
    required double average,
    required List<Matiere> matieres,
    required Matiere? best,
    required Matiere? worst,
  }) {
    final notes = matieres
        .map((m) => (m.note ?? 0).clamp(0, 20).toDouble())
        .toList(growable: false);
    final count = notes.length;
    final passedCount = notes.where((n) => n >= 10).length;

    double stdDev = 0;
    if (count >= 2) {
      final mean = notes.fold<double>(0, (a, c) => a + c) / count;
      final variance =
          notes.fold<double>(
            0,
            (a, c) => a + math.pow(c - mean, 2).toDouble(),
          ) /
          (count - 1);
      stdDev = math.sqrt(variance);
    }

    return _StatsSummary(
      average: average.clamp(0, 20).toDouble(),
      count: count,
      passedCount: passedCount,
      stdDev: stdDev,
      best: best,
      worst: worst,
    );
  }

  String get bestName => best?.nom ?? '-';
  String get worstName => worst?.nom ?? '-';

  String get bestNoteLabel =>
      best?.note == null ? '-' : '${best!.note!.toStringAsFixed(2)}/20';
  String get worstNoteLabel =>
      worst?.note == null ? '-' : '${worst!.note!.toStringAsFixed(2)}/20';

  String get stabilityLabel {
    if (count < 2) return '—';
    if (stdDev <= 1.3) return 'Très stable';
    if (stdDev <= 2.5) return 'Stable';
    return 'Variable';
  }

  String? get stabilityDetail {
    if (count < 2) return null;
    return 'σ ${stdDev.toStringAsFixed(1)}';
  }
}
