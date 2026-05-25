import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iconsax/iconsax.dart';

import '../widgets/animated_card.dart';
import '../widgets/app_palette.dart';
import '../widgets/gradient_background.dart';
import '../widgets/page_transitions.dart';
import 'home_screen.dart';
import 'notes_screen.dart';

class FiliereScreen extends StatelessWidget {
  final StudyLevel level;

  const FiliereScreen({super.key, required this.level});

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;
    final titleColor = b == Brightness.dark
        ? AppPalette.white
        : AppPalette.deepNavy;
    final subtitleColor = Colors.white.withValues(
      alpha: b == Brightness.dark ? 0.72 : 0.72,
    );

    final filieres = _filieresFor(level);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GradientBackground(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: Icon(Iconsax.arrow_left_2, color: subtitleColor),
                      ),
                      const SizedBox(width: 6),
                      Hero(
                        tag: 'hero_logo',
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                (b == Brightness.dark
                                        ? AppPalette.glowBlue
                                        : AppPalette.royalBlue)
                                    .withValues(alpha: 0.95),
                                AppPalette.orange.withValues(alpha: 0.85),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              level == StudyLevel.lycee
                                  ? 'Lycée'
                                  : 'Université',
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(
                                    color: titleColor,
                                    fontWeight: FontWeight.w900,
                                  ),
                            ),
                            Text(
                              'Choisis ta filière pour générer les matières automatiquement.',
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: subtitleColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  )
                  .animate()
                  .fadeIn(duration: 420.ms)
                  .slideY(
                    begin: 0.12,
                    end: 0,
                    duration: 520.ms,
                    curve: Curves.easeOutCubic,
                  ),
              const SizedBox(height: 18),
              Expanded(
                child: GridView.builder(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.only(bottom: 24),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    childAspectRatio: 1.0,
                  ),
                  itemCount: filieres.length,
                  itemBuilder: (context, index) {
                    final item = filieres[index];
                    return _FiliereCard(
                      item: item,
                      index: index,
                      onTap: () {
                        Navigator.of(context).push(
                          PageTransitions.fadeSlide(
                            NotesScreen(
                              level: level,
                              filiereId: item.id,
                              filiereLabel: item.label,
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FiliereCard extends StatelessWidget {
  final _Filiere item;
  final int index;
  final VoidCallback onTap;

  const _FiliereCard({
    required this.item,
    required this.index,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;
    final titleColor = b == Brightness.dark
        ? AppPalette.white
        : AppPalette.deepNavy;

    return AnimatedCard(
          heroTag: 'filiere_${item.id}',
          onTap: onTap,
          radius: 30,
          padding: const EdgeInsets.all(16),
          child: Stack(
            children: [
              Positioned(
                right: -20,
                top: -30,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        item.accent.withValues(
                          alpha: b == Brightness.dark ? 0.35 : 0.22,
                        ),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _FiliereIconBadge(icon: item.icon, accent: item.accent),
                  const Spacer(),
                  Text(
                    item.label,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: titleColor,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.2,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item.subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.white.withValues(
                        alpha: b == Brightness.dark ? 0.70 : 0.70,
                      ),
                      height: 1.2,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        )
        .animate(delay: (index * 80).ms)
        .fadeIn(duration: 440.ms)
        .slideY(
          begin: 0.12,
          end: 0,
          duration: 520.ms,
          curve: Curves.easeOutCubic,
        );
  }
}

class _FiliereIconBadge extends StatelessWidget {
  final IconData icon;
  final Color accent;

  const _FiliereIconBadge({required this.icon, required this.accent});

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;

    final bg = (b == Brightness.dark ? AppPalette.deepNavy : AppPalette.white)
        .withValues(alpha: b == Brightness.dark ? 0.16 : 0.62);
    final border = accent.withValues(alpha: b == Brightness.dark ? 0.32 : 0.22);

    return Container(
      width: 46,
      height: 46,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: bg,
        border: Border.all(color: border, width: 1.1),
        boxShadow: [
          BoxShadow(
            color: accent.withValues(alpha: b == Brightness.dark ? 0.18 : 0.10),
            blurRadius: 18,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Center(
        child: ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (rect) {
            return LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                accent.withValues(alpha: 0.96),
                AppPalette.orange.withValues(alpha: 0.90),
              ],
            ).createShader(rect);
          },
          child: Icon(icon, size: 24, color: Colors.white),
        ),
      ),
    );
  }
}

List<_Filiere> _filieresFor(StudyLevel level) {
  final base = <_Filiere>[
    _Filiere(
      id: 'sm',
      label: 'SM',
      subtitle: 'Maths & Sciences',
      icon: Iconsax.math,
      accent: AppPalette.royalBlue,
    ),
    _Filiere(
      id: 'pc',
      label: 'PC',
      subtitle: 'Physique-Chimie',
      icon: Iconsax.flash_1,
      accent: AppPalette.glowBlue,
    ),
    _Filiere(
      id: 'svt',
      label: 'SVT',
      subtitle: 'Bio & Terre',
      icon: Iconsax.heart,
      accent: const Color(0xFF25D39A),
    ),
    _Filiere(
      id: 'eco',
      label: 'Économie',
      subtitle: 'Gestion & Comptabilité',
      icon: Iconsax.chart_21,
      accent: AppPalette.orange,
    ),
    _Filiere(
      id: 'lettres',
      label: 'Lettres',
      subtitle: 'Langues & Humanités',
      icon: Iconsax.book,
      accent: const Color(0xFFB074FF),
    ),
    _Filiere(
      id: 'tech',
      label: 'Technique',
      subtitle: 'STI / STG',
      icon: Iconsax.cpu,
      accent: const Color(0xFF00C2FF),
    ),
  ];

  if (level == StudyLevel.universite) {
    return [
      ...base,
      _Filiere(
        id: 'smp',
        label: 'SMP',
        subtitle: 'Sciences Matière Phys.',
        icon: Iconsax.lamp,
        accent: const Color(0xFFFFC14A),
      ),
      _Filiere(
        id: 'smi',
        label: 'SMI',
        subtitle: 'Informatique',
        icon: Iconsax.code,
        accent: const Color(0xFF19E3FF),
      ),
    ];
  }

  return base;
}

class _Filiere {
  final String id;
  final String label;
  final String subtitle;
  final IconData icon;
  final Color accent;

  const _Filiere({
    required this.id,
    required this.label,
    required this.subtitle,
    required this.icon,
    required this.accent,
  });
}
