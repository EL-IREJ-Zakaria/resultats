import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iconsax/iconsax.dart';
import 'package:lottie/lottie.dart';

import '../services/calculator_service.dart';
import '../widgets/app_palette.dart';
import '../widgets/custom_button.dart';
import '../widgets/gradient_background.dart';
import '../widgets/glass_container.dart';
import '../widgets/page_transitions.dart';
import 'filiere_screen.dart';

enum StudyLevel { lycee, universite }

class HomeScreen extends StatefulWidget {
  final ValueNotifier<ThemeMode> themeMode;

  const HomeScreen({super.key, required this.themeMode});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _navIndex = 0;

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GradientBackground(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _TopBar(themeMode: widget.themeMode, onShowAbout: _showAbout),
              const SizedBox(height: 18),
              _LogoBlock(brightness: b),
              const SizedBox(height: 18),
              LayoutBuilder(
                builder: (context, constraints) {
                  return Hero(
                        tag: 'hero_greeting',
                        child: GlassContainer(
                          width: constraints.maxWidth,
                          height: 124,
                          borderRadius: 30,
                          padding: const EdgeInsets.all(18),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 54,
                                height: 54,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(18),
                                  child: DecoratedBox(
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          (b == Brightness.dark
                                                  ? AppPalette.glowBlue
                                                  : AppPalette.royalBlue)
                                              .withValues(alpha: 0.95),
                                          AppPalette.orange.withValues(
                                            alpha: 0.85,
                                          ),
                                        ],
                                      ),
                                    ),
                                    child: Center(
                                      child: Icon(
                                        Iconsax.magicpen,
                                        color: b == Brightness.dark
                                            ? AppPalette.deepNavy
                                            : AppPalette.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Bienvenue',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge
                                          ?.copyWith(
                                            fontWeight: FontWeight.w800,
                                            color: b == Brightness.dark
                                                ? AppPalette.white
                                                : AppPalette.deepNavy,
                                          ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      'Calcule tes moyennes, simule ton Bac, et visualise tes performances — 100% hors ligne.',
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            color: Colors.white.withValues(
                                              alpha: b == Brightness.dark
                                                  ? 0.70
                                                  : 0.70,
                                            ),
                                            height: 1.25,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                      .animate()
                      .fadeIn(duration: 500.ms)
                      .slideY(
                        begin: 0.10,
                        end: 0,
                        duration: 520.ms,
                        curve: Curves.easeOutCubic,
                      );
                },
              ),
              const Spacer(),
              CustomButton(
                label: 'Lycée',
                icon: Iconsax.teacher,
                onTap: () => _openLevel(StudyLevel.lycee),
              ),
              const SizedBox(height: 14),
              CustomButton(
                label: 'Université',
                icon: Iconsax.book_1,
                onTap: () => _openLevel(StudyLevel.universite),
                accent: b == Brightness.dark
                    ? AppPalette.orange
                    : AppPalette.deepNavy,
              ),
              const SizedBox(height: 18),
              _BottomNav(
                index: _navIndex,
                onChanged: (i) {
                  setState(() => _navIndex = i);
                  if (i == 1) {
                    _showStats();
                  }
                  if (i == 2) {
                    _toggleTheme();
                  }
                },
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  void _openLevel(StudyLevel level) {
    Navigator.of(
      context,
    ).push(PageTransitions.fadeSlide(FiliereScreen(level: level)));
  }

  void _toggleTheme() {
    widget.themeMode.value = widget.themeMode.value == ThemeMode.dark
        ? ThemeMode.light
        : ThemeMode.dark;
  }

  void _showAbout() {
    final b = Theme.of(context).brightness;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: ClipRRect(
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
                              'Nqti',
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.w900,
                                    color: b == Brightness.dark
                                        ? AppPalette.white
                                        : AppPalette.deepNavy,
                                  ),
                            ),
                            const Spacer(),
                            IconButton(
                              onPressed: () => Navigator.of(context).pop(),
                              icon: Icon(
                                Iconsax.close_circle,
                                color: Colors.white.withValues(
                                  alpha: b == Brightness.dark ? 0.70 : 0.70,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Calculatrice de notes premium (Maroc)\n• Hors ligne\n• Sans base de données\n• Animations fluides',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: Colors.white.withValues(
                                  alpha: b == Brightness.dark ? 0.72 : 0.75,
                                ),
                                height: 1.25,
                              ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Astuce: appuie sur la lune/soleil pour basculer le thème.',
                                style: Theme.of(context).textTheme.labelLarge
                                    ?.copyWith(
                                      color: Colors.white.withValues(
                                        alpha: b == Brightness.dark
                                            ? 0.72
                                            : 0.75,
                                      ),
                                      fontWeight: FontWeight.w700,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            )
            .animate()
            .slideY(
              begin: 0.25,
              end: 0,
              duration: 420.ms,
              curve: Curves.easeOutCubic,
            )
            .fadeIn(duration: 260.ms);
      },
    );
  }

  void _showStats() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _StatsSheet(),
    );
  }
}

class _TopBar extends StatelessWidget {
  final ValueNotifier<ThemeMode> themeMode;
  final VoidCallback onShowAbout;

  const _TopBar({required this.themeMode, required this.onShowAbout});

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;
    return Row(
      children: [
        Text(
          'Nqti',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w900,
            letterSpacing: 0.2,
            color: b == Brightness.dark
                ? AppPalette.white
                : AppPalette.deepNavy,
          ),
        ).animate().fadeIn(duration: 520.ms),
        const Spacer(),
        IconButton(
          onPressed: onShowAbout,
          icon: Icon(
            Iconsax.info_circle,
            color: Colors.white.withValues(
              alpha: b == Brightness.dark ? 0.75 : 0.75,
            ),
          ),
        ),
        ValueListenableBuilder(
          valueListenable: themeMode,
          builder: (context, mode, _) {
            final isDark = mode == ThemeMode.dark;
            return IconButton(
              onPressed: () {
                themeMode.value = isDark ? ThemeMode.light : ThemeMode.dark;
              },
              icon: Icon(
                isDark ? Iconsax.sun_1 : Iconsax.moon,
                color: Colors.white.withValues(
                  alpha: b == Brightness.dark ? 0.75 : 0.75,
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _StatsSheet extends StatefulWidget {
  const _StatsSheet();

  @override
  State<_StatsSheet> createState() => _StatsSheetState();
}

class _StatsSheetState extends State<_StatsSheet> {
  static const _calculator = CalculatorService();

  double _average = 12.0;

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;
    final titleColor = b == Brightness.dark
        ? AppPalette.white
        : AppPalette.deepNavy;
    final subColor = Colors.white.withValues(
      alpha: b == Brightness.dark ? 0.72 : 0.75,
    );

    final mention = _calculator.calculateMention(_average);
    final next = _nextTarget(_average);

    return Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: ClipRRect(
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
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(18, 14, 18, 18),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Statistiques',
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  color: titleColor,
                                  fontWeight: FontWeight.w900,
                                ),
                          ),
                          const Spacer(),
                          IconButton(
                            onPressed: () => Navigator.of(context).pop(),
                            icon: Icon(Iconsax.close_circle, color: subColor),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Aperçu rapide des seuils de mention + un petit diagramme pour te situer.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: subColor,
                          fontWeight: FontWeight.w600,
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 14),
                      _MentionScaleCard(average: _average, mention: mention),
                      const SizedBox(height: 12),
                      _StatsTiles(
                        average: _average,
                        mention: mention,
                        nextTarget: next,
                      ),
                      const SizedBox(height: 12),
                      _AverageSlider(
                        value: _average,
                        onChanged: (v) => setState(() => _average = v),
                      ),
                    ],
                  ),
                ),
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
        );
  }

  _NextTarget? _nextTarget(double avg) {
    if (avg < 10) return const _NextTarget(target: 10, label: 'Passable');
    if (avg < 12) return const _NextTarget(target: 12, label: 'Assez Bien');
    if (avg < 14) return const _NextTarget(target: 14, label: 'Bien');
    if (avg < 16) return const _NextTarget(target: 16, label: 'Très Bien');
    return null;
  }
}

class _NextTarget {
  final double target;
  final String label;

  const _NextTarget({required this.target, required this.label});
}

class _MentionScaleCard extends StatelessWidget {
  final double average;
  final String mention;

  const _MentionScaleCard({required this.average, required this.mention});

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;
    final titleColor = b == Brightness.dark
        ? AppPalette.white
        : AppPalette.deepNavy;
    final subColor = Colors.white.withValues(
      alpha: b == Brightness.dark ? 0.72 : 0.75,
    );

    final bg = Colors.white.withValues(
      alpha: b == Brightness.dark ? 0.06 : 0.55,
    );
    final border = Colors.white.withValues(
      alpha: b == Brightness.dark ? 0.14 : 0.22,
    );

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        color: bg,
        border: Border.all(color: border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Iconsax.chart_21, color: subColor, size: 18),
              const SizedBox(width: 8),
              Text(
                'Diagramme des mentions',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: titleColor,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(999),
                  color: _mentionColor(
                    average,
                  ).withValues(alpha: b == Brightness.dark ? 0.18 : 0.14),
                  border: Border.all(
                    color: _mentionColor(average).withValues(alpha: 0.30),
                  ),
                ),
                child: Text(
                  mention,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: titleColor,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _MentionScale(average: average),
          const SizedBox(height: 10),
          Row(
            children: [
              Text(
                '${average.toStringAsFixed(2)}/20',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: titleColor,
                  fontWeight: FontWeight.w900,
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
                              alpha: b == Brightness.dark ? 0.10 : 0.22,
                            ),
                          ),
                          child: const SizedBox.expand(),
                        ),
                        FractionallySizedBox(
                          widthFactor: (average / 20).clamp(0.0, 1.0),
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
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
            ],
          ),
        ],
      ),
    );
  }

  Color _mentionColor(double average) {
    if (average >= 16) return const Color(0xFF25D39A);
    if (average >= 14) return AppPalette.glowBlue;
    if (average >= 12) return AppPalette.orange;
    if (average >= 10) return const Color(0xFFFFC14A);
    return const Color(0xFFFF5A7A);
  }
}

class _MentionScale extends StatelessWidget {
  final double average;

  const _MentionScale({required this.average});

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;
    final titleColor = b == Brightness.dark
        ? AppPalette.white
        : AppPalette.deepNavy;
    final markerX = (average / 20).clamp(0.0, 1.0);

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final x = (width * markerX).clamp(0.0, width);

        return SizedBox(
          height: 44,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: Row(
                  children: const [
                    Expanded(
                      flex: 10,
                      child: _ScaleSegment(color: Color(0xFFFF5A7A)),
                    ),
                    Expanded(
                      flex: 2,
                      child: _ScaleSegment(color: Color(0xFFFFC14A)),
                    ),
                    Expanded(
                      flex: 2,
                      child: _ScaleSegment(color: Color(0xFFFF8A3D)),
                    ),
                    Expanded(
                      flex: 2,
                      child: _ScaleSegment(color: Color(0xFF2FA4FF)),
                    ),
                    Expanded(
                      flex: 4,
                      child: _ScaleSegment(color: Color(0xFF25D39A)),
                    ),
                  ],
                ),
              ),
              Positioned(
                left: x - 7,
                top: -2,
                child: Column(
                  children: [
                    Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: titleColor,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(
                              alpha: b == Brightness.dark ? 0.25 : 0.12,
                            ),
                            blurRadius: 14,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      width: 2,
                      height: 26,
                      decoration: BoxDecoration(
                        color: titleColor.withValues(alpha: 0.85),
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ScaleSegment extends StatelessWidget {
  final Color color;

  const _ScaleSegment({required this.color});

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.withValues(alpha: b == Brightness.dark ? 0.85 : 0.75),
            color.withValues(alpha: b == Brightness.dark ? 0.55 : 0.50),
          ],
        ),
      ),
      child: const SizedBox.expand(),
    );
  }
}

class _StatsTiles extends StatelessWidget {
  final double average;
  final String mention;
  final _NextTarget? nextTarget;

  const _StatsTiles({
    required this.average,
    required this.mention,
    required this.nextTarget,
  });

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;
    final titleColor = b == Brightness.dark
        ? AppPalette.white
        : AppPalette.deepNavy;
    final subColor = Colors.white.withValues(
      alpha: b == Brightness.dark ? 0.72 : 0.75,
    );

    final bg = Colors.white.withValues(
      alpha: b == Brightness.dark ? 0.06 : 0.55,
    );
    final border = Colors.white.withValues(
      alpha: b == Brightness.dark ? 0.14 : 0.22,
    );

    final next = nextTarget;
    final delta = next == null
        ? null
        : (next.target - average).clamp(0, 20).toDouble();

    Widget tile({
      required IconData icon,
      required String label,
      required String value,
      String? subtitle,
      required Color accent,
    }) {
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
                      subtitle,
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

    return LayoutBuilder(
      builder: (context, constraints) {
        final w = (constraints.maxWidth - 10) / 2;
        return Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            SizedBox(
              width: w,
              child: tile(
                icon: Iconsax.document_text,
                label: 'Mention',
                value: mention,
                subtitle: 'Seuils officieux',
                accent: b == Brightness.dark
                    ? AppPalette.glowBlue
                    : AppPalette.royalBlue,
              ),
            ),
            SizedBox(
              width: w,
              child: tile(
                icon: Iconsax.trend_up,
                label: 'Objectif',
                value: next == null ? 'Top' : next.label,
                subtitle: next == null
                    ? '≥ 16'
                    : 'À ${next.target.toStringAsFixed(0)}',
                accent: AppPalette.orange,
              ),
            ),
            SizedBox(
              width: w,
              child: tile(
                icon: Iconsax.timer_1,
                label: 'Écart',
                value: delta == null ? '0.00' : '+${delta.toStringAsFixed(2)}',
                subtitle: delta == null ? '—' : 'pour atteindre',
                accent: const Color(0xFF25D39A),
              ),
            ),
            SizedBox(
              width: w,
              child: tile(
                icon: Iconsax.activity,
                label: 'Progression',
                value: '${((average / 20).clamp(0.0, 1.0) * 100).round()}%',
                subtitle: 'sur 20',
                accent: const Color(0xFFFFC14A),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _AverageSlider extends StatelessWidget {
  final double value;
  final ValueChanged<double> onChanged;

  const _AverageSlider({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;
    final subColor = Colors.white.withValues(
      alpha: b == Brightness.dark ? 0.72 : 0.75,
    );
    final active = b == Brightness.dark
        ? AppPalette.glowBlue
        : AppPalette.royalBlue;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Moyenne (démo)',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: subColor,
                fontWeight: FontWeight.w800,
              ),
            ),
            const Spacer(),
            Text(
              '${value.toStringAsFixed(2)}/20',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: subColor,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: active,
            inactiveTrackColor: Colors.white.withValues(
              alpha: b == Brightness.dark ? 0.10 : 0.20,
            ),
            thumbColor: b == Brightness.dark
                ? AppPalette.white
                : AppPalette.deepNavy,
          ),
          child: Slider(
            min: 0,
            max: 20,
            value: value.clamp(0.0, 20.0),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}

class _LogoBlock extends StatelessWidget {
  final Brightness brightness;

  const _LogoBlock({required this.brightness});

  @override
  Widget build(BuildContext context) {
    final titleColor = brightness == Brightness.dark
        ? AppPalette.white
        : AppPalette.deepNavy;
    final accent = brightness == Brightness.dark
        ? AppPalette.glowBlue
        : AppPalette.royalBlue;

    return Row(
      children: [
        Hero(
          tag: 'hero_logo',
          child: SizedBox(
            width: 64,
            height: 64,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      accent.withValues(alpha: 0.95),
                      AppPalette.orange.withValues(alpha: 0.85),
                    ],
                  ),
                ),
                child: Center(
                  child: Lottie.asset(
                    'assets/lottie/splash_orb.json',
                    fit: BoxFit.contain,
                    repeat: true,
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                    'Nqti',
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontWeight: FontWeight.w900,
                      color: titleColor,
                      height: 0.95,
                    ),
                  )
                  .animate()
                  .fadeIn(duration: 560.ms)
                  .slideX(
                    begin: -0.10,
                    end: 0,
                    duration: 620.ms,
                    curve: Curves.easeOutCubic,
                  ),
              const SizedBox(height: 6),
              Text(
                    'Futuristic grade calculator for Moroccan students.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withValues(
                        alpha: brightness == Brightness.dark ? 0.70 : 0.70,
                      ),
                      fontWeight: FontWeight.w600,
                    ),
                  )
                  .animate(delay: 120.ms)
                  .fadeIn(duration: 520.ms)
                  .slideY(
                    begin: 0.15,
                    end: 0,
                    duration: 560.ms,
                    curve: Curves.easeOutCubic,
                  ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BottomNav extends StatelessWidget {
  final int index;
  final ValueChanged<int> onChanged;

  const _BottomNav({required this.index, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;
    final bg = Colors.white.withValues(
      alpha: b == Brightness.dark ? 0.06 : 0.55,
    );
    final border = Colors.white.withValues(
      alpha: b == Brightness.dark ? 0.14 : 0.24,
    );
    final active = b == Brightness.dark
        ? AppPalette.glowBlue
        : AppPalette.royalBlue;

    Widget item({required int i, required IconData icon}) {
      final selected = i == index;
      return Expanded(
        child: GestureDetector(
          onTap: () => onChanged(i),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOutCubic,
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              color: selected
                  ? active.withValues(alpha: b == Brightness.dark ? 0.16 : 0.14)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Icon(
              icon,
              color: selected
                  ? (b == Brightness.dark
                        ? AppPalette.white
                        : AppPalette.deepNavy)
                  : Colors.white.withValues(
                      alpha: b == Brightness.dark ? 0.72 : 0.75,
                    ),
            ),
          ),
        ),
      );
    }

    return ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: bg,
              border: Border.all(color: border),
            ),
            child: Row(
              children: [
                item(i: 0, icon: Iconsax.home_2),
                item(i: 1, icon: Iconsax.activity),
                item(i: 2, icon: Iconsax.moon),
              ],
            ),
          ),
        )
        .animate()
        .fadeIn(duration: 480.ms)
        .slideY(
          begin: 0.25,
          end: 0,
          duration: 560.ms,
          curve: Curves.easeOutCubic,
        );
  }
}
