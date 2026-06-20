import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iconsax/iconsax.dart';

import '../models/matiere.dart';
import '../services/calculator_service.dart';
import '../widgets/animated_card.dart';
import '../widgets/animated_text_field.dart';
import '../widgets/app_palette.dart';
import '../widgets/custom_button.dart';
import '../widgets/gradient_background.dart';
import '../widgets/page_transitions.dart';
import '../widgets/shimmer_loading.dart';
import 'result_screen.dart';
import 'home_screen.dart';

class NotesScreen extends StatefulWidget {
  final StudyLevel level;
  final String filiereId;
  final String filiereLabel;

  const NotesScreen({
    super.key,
    required this.level,
    required this.filiereId,
    required this.filiereLabel,
  });

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final CalculatorService _calculator = const CalculatorService();

  bool _loading = true;
  int _modeIndex = 0; // 0: Moyenne, 1: Bac (only for lycée)

  late List<_MatiereInput> _inputs;

  // BAC simulation inputs
  final TextEditingController _nationalCtrl = TextEditingController();
  final TextEditingController _regionalCtrl = TextEditingController();
  double _weightNational = 0.75;
  double _weightRegional = 0.25;
  double _targetBac = 12;

  @override
  void initState() {
    super.initState();
    _inputs = _templates(widget.level, widget.filiereId)
        .map((m) => _MatiereInput(matiere: m, noteCtrl: TextEditingController()))
        .toList(growable: true);

    Future<void>.delayed(650.ms, () {
      if (!mounted) return;
      setState(() => _loading = false);
    });
  }

  @override
  void dispose() {
    for (final i in _inputs) {
      i.noteCtrl.dispose();
    }
    _nationalCtrl.dispose();
    _regionalCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;
    final titleColor = b == Brightness.dark ? AppPalette.white : AppPalette.deepNavy;
    final subColor = Colors.white.withValues(alpha: b == Brightness.dark ? 0.72 : 0.72);

    final hasBacMode = widget.level == StudyLevel.lycee;

    return Scaffold(
      backgroundColor: Colors.transparent,
      resizeToAvoidBottomInset: true,
      body: GradientBackground(
        safeArea: false,
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: Icon(Iconsax.arrow_left_2, color: subColor),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Hero(
                        tag: 'filiere_${widget.filiereId}',
                        child: Material(
                          color: Colors.transparent,
                          child: Text(
                            widget.filiereLabel,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  color: titleColor,
                                  fontWeight: FontWeight.w900,
                                ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      onPressed: _openSimulateSheet,
                      icon: Icon(Iconsax.magicpen, color: subColor),
                      tooltip: 'Simuler',
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                child: Text(
                  widget.level == StudyLevel.lycee ? 'Notes & Coefficients' : 'Modules & Coefficients',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: subColor,
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
              const SizedBox(height: 14),
              if (hasBacMode)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: _ModeSwitch(
                    index: _modeIndex,
                    labels: const ['Moyenne', 'BAC'],
                    onChanged: (i) => setState(() => _modeIndex = i),
                  ),
                )
              else
                const SizedBox(height: 0),
              const SizedBox(height: 14),
              Expanded(
                child: AnimatedSwitcher(
                  duration: 420.ms,
                  switchInCurve: Curves.easeOutCubic,
                  switchOutCurve: Curves.easeInCubic,
                  child: _loading
                      ? _LoadingList()
                      : (_modeIndex == 1 && hasBacMode ? _buildBac(context) : _buildMoyenne(context)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMoyenne(BuildContext context) {
    final b = Theme.of(context).brightness;
    final textColor = b == Brightness.dark ? AppPalette.white : AppPalette.deepNavy;
    final hintColor = Colors.white.withValues(alpha: b == Brightness.dark ? 0.70 : 0.70);

    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            physics: const BouncingScrollPhysics(),
            itemCount: _inputs.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final item = _inputs[index];
              return AnimatedCard(
                radius: 30,
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.matiere.nom,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w900,
                                  color: textColor,
                                ),
                          ),
                        ),
                        _CoefChip(
                          coef: item.coefficient,
                          onMinus: () => setState(() => item.coefficient = math.max(1, item.coefficient - 1)),
                          onPlus: () => setState(() => item.coefficient = math.min(12, item.coefficient + 1)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: AnimatedTextField(
                            controller: item.noteCtrl,
                            label: 'Note',
                            suffix: '/20',
                            onChanged: (_) => setState(() {}),
                          ),
                        ),
                        const SizedBox(width: 12),
                        IconButton(
                          onPressed: () {
                            item.noteCtrl.clear();
                            setState(() {});
                          },
                          icon: Icon(Iconsax.trash, color: hintColor),
                          tooltip: 'Vider',
                        ),
                      ],
                    ),
                  ],
                ),
              )
                  .animate(delay: (index * 55).ms)
                  .fadeIn(duration: 360.ms)
                  .slideY(begin: 0.08, end: 0, duration: 420.ms, curve: Curves.easeOutCubic);
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            children: [
              if (widget.level == StudyLevel.universite)
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _addModule,
                        icon: const Icon(Iconsax.add_circle),
                        label: const Text('Ajouter'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: textColor,
                          side: BorderSide(color: Colors.white.withValues(alpha: b == Brightness.dark ? 0.18 : 0.26)),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ).animate().fadeIn(duration: 280.ms),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _reset,
                        icon: const Icon(Iconsax.refresh),
                        label: const Text('Réinitialiser'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: textColor,
                          side: BorderSide(color: Colors.white.withValues(alpha: b == Brightness.dark ? 0.18 : 0.26)),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ).animate().fadeIn(duration: 280.ms),
                    ),
                  ],
                ),
              const SizedBox(height: 12),
              CustomButton(
                label: 'Calculer',
                icon: Iconsax.tick_circle,
                onTap: _calculateAverage,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBac(BuildContext context) {
    final b = Theme.of(context).brightness;
    final textColor = b == Brightness.dark ? AppPalette.white : AppPalette.deepNavy;
    final subColor = Colors.white.withValues(alpha: b == Brightness.dark ? 0.72 : 0.72);
    final accent = b == Brightness.dark ? AppPalette.glowBlue : AppPalette.royalBlue;

    final nat = _parse(_nationalCtrl.text);
    final reg = _parse(_regionalCtrl.text);
    final res = _calculator.simulateBac(
      nationalAverage: nat ?? 0,
      regionalAverage: reg ?? 0,
      nationalWeight: _weightNational,
      regionalWeight: _weightRegional,
    );
    final requiredNational = _calculator.requiredNationalForTarget(
      targetAverage: _targetBac,
      regionalAverage: reg ?? 0,
      nationalWeight: _weightNational,
      regionalWeight: _weightRegional,
    );

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      physics: const BouncingScrollPhysics(),
      children: [
        AnimatedCard(
          radius: 30,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Simulation Bac',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: textColor,
                      fontWeight: FontWeight.w900,
                    ),
              ),
              const SizedBox(height: 6),
              Text(
                'Ajuste tes moyennes (National/Regional) et les poids. Tout est calculé localement.',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: subColor,
                      fontWeight: FontWeight.w600,
                      height: 1.2,
                    ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: AnimatedTextField(
                      controller: _nationalCtrl,
                      label: 'National',
                      suffix: '/20',
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AnimatedTextField(
                      controller: _regionalCtrl,
                      label: 'Régional',
                      suffix: '/20',
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              _WeightSlider(
                label: 'Poids National',
                value: _weightNational,
                active: accent,
                onChanged: (v) => setState(() => _weightNational = v),
              ),
              const SizedBox(height: 10),
              _WeightSlider(
                label: 'Poids Régional',
                value: _weightRegional,
                active: AppPalette.orange,
                onChanged: (v) => setState(() => _weightRegional = v),
              ),
            ],
          ),
        ).animate().fadeIn(duration: 440.ms).slideY(begin: 0.10, end: 0, duration: 520.ms, curve: Curves.easeOutCubic),
        const SizedBox(height: 12),
        AnimatedCard(
          radius: 30,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Résultat estimé',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: textColor,
                      fontWeight: FontWeight.w900,
                    ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      res.finalAverage.toStringAsFixed(2),
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                            color: textColor,
                            fontWeight: FontWeight.w900,
                            height: 0.95,
                          ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(999),
                      color: (res.pass ? const Color(0xFF25D39A) : AppPalette.orange).withValues(alpha: b == Brightness.dark ? 0.18 : 0.14),
                      border: Border.all(
                        color: (res.pass ? const Color(0xFF25D39A) : AppPalette.orange).withValues(alpha: 0.30),
                      ),
                    ),
                    child: Text(
                      res.mention,
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: textColor,
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'Objectif: ${_targetBac.toStringAsFixed(1)}/20  •  National requis ≈ ${requiredNational.toStringAsFixed(2)}/20',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: subColor,
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        activeTrackColor: accent,
                        inactiveTrackColor: Colors.white.withValues(alpha: b == Brightness.dark ? 0.10 : 0.20),
                        thumbColor: AppPalette.orange,
                      ),
                      child: Slider(
                        min: 10,
                        max: 18,
                        value: _targetBac,
                        divisions: 16,
                        label: _targetBac.toStringAsFixed(1),
                        onChanged: (v) => setState(() => _targetBac = v),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              CustomButton(
                label: 'Voir le résultat',
                icon: Iconsax.arrow_right_3,
                onTap: () {
                  Navigator.of(context).push(
                    PageTransitions.fadeSlide(
                      ResultScreen(
                        average: res.finalAverage,
                        mention: res.mention,
                        matieres: const [],
                        title: 'Résultat Bac (simulation)',
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ).animate(delay: 140.ms).fadeIn(duration: 440.ms).slideY(begin: 0.10, end: 0, duration: 520.ms, curve: Curves.easeOutCubic),
      ],
    );
  }

  void _calculateAverage() {
    final matieres = _inputs
        .map(
          (i) => i.matiere.copyWith(
                coefficient: i.coefficient,
                note: _parse(i.noteCtrl.text),
              ),
        )
        .toList();

    final hasAnyNote = matieres.any((m) => m.note != null);
    if (!hasAnyNote) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Saisis au moins une note pour calculer.'),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        ),
      );
      return;
    }

    final avg = _calculator.calculateAverage(matieres);
    final mention = _calculator.calculateMention(avg);

    Navigator.of(context).push(
      PageTransitions.fadeSlide(
        ResultScreen(
          average: avg,
          mention: mention,
          matieres: matieres,
          title: 'Résultat',
        ),
      ),
    );
  }

  void _addModule() {
    final next = _inputs.length + 1;
    setState(() {
      _inputs.add(
        _MatiereInput(
          matiere: Matiere(nom: 'Module $next', coefficient: 1),
          noteCtrl: TextEditingController(),
        ),
      );
    });
  }

  void _reset() {
    for (final i in _inputs) {
      i.noteCtrl.clear();
    }
    setState(() {});
  }

  void _openSimulateSheet() {
    final b = Theme.of(context).brightness;
    final textColor = b == Brightness.dark ? AppPalette.white : AppPalette.deepNavy;
    final subColor = Colors.white.withValues(alpha: b == Brightness.dark ? 0.72 : 0.72);

    final ctrlTarget = TextEditingController(text: '12.00');
    final ctrlCurrent = TextEditingController(text: _calculator.calculateAverage(_currentMatieres()).toStringAsFixed(2));

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return Padding(
          padding: EdgeInsets.fromLTRB(16, 0, 16, MediaQuery.of(context).viewInsets.bottom + 16),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(32),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: (b == Brightness.dark ? AppPalette.darkSurface : AppPalette.white).withValues(alpha: 0.92),
                border: Border.all(color: (b == Brightness.dark ? AppPalette.glowBlue : AppPalette.royalBlue).withValues(alpha: 0.22)),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 14, 18, 18),
                child: StatefulBuilder(
                  builder: (context, setSheet) {
                    final current = _parse(ctrlCurrent.text) ?? 0;
                    final target = _parse(ctrlTarget.text) ?? 12;
                    final diff = target - current;
                    final msg = diff <= 0
                        ? 'Objectif atteint. Garde le rythme.'
                        : 'Il te manque environ ${diff.toStringAsFixed(2)} points sur la moyenne.';

                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Simulateur',
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    color: textColor,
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
                          msg,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: subColor,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            Expanded(
                              child: AnimatedTextField(
                                controller: ctrlCurrent,
                                label: 'Moyenne actuelle',
                                suffix: '/20',
                                onChanged: (_) => setSheet(() {}),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: AnimatedTextField(
                                controller: ctrlTarget,
                                label: 'Objectif',
                                suffix: '/20',
                                onChanged: (_) => setSheet(() {}),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        CustomButton(
                          label: 'Mettre à jour',
                          icon: Iconsax.refresh,
                          onTap: () => setSheet(() {}),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ).animate().fadeIn(duration: 220.ms).slideY(begin: 0.25, end: 0, duration: 420.ms, curve: Curves.easeOutCubic),
        );
      },
    ).whenComplete(() {
      ctrlTarget.dispose();
      ctrlCurrent.dispose();
    });
  }

  List<Matiere> _currentMatieres() {
    return _inputs
        .map((i) => i.matiere.copyWith(coefficient: i.coefficient, note: _parse(i.noteCtrl.text)))
        .toList(growable: false);
  }

  double? _parse(String raw) {
    final normalized = raw.trim().replaceAll(',', '.');
    if (normalized.isEmpty) return null;
    return double.tryParse(normalized);
  }
}

class _MatiereInput {
  final Matiere matiere;
  final TextEditingController noteCtrl;
  double coefficient;

  _MatiereInput({
    required this.matiere,
    required this.noteCtrl,
  }) : coefficient = matiere.coefficient;
}

class _CoefChip extends StatelessWidget {
  final double coef;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  const _CoefChip({
    required this.coef,
    required this.onMinus,
    required this.onPlus,
  });

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;
    final textColor = b == Brightness.dark ? AppPalette.white : AppPalette.deepNavy;
    final border = Colors.white.withValues(alpha: b == Brightness.dark ? 0.16 : 0.25);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: border),
        color: Colors.white.withValues(alpha: b == Brightness.dark ? 0.05 : 0.35),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: onMinus,
            child: Icon(Iconsax.minus_cirlce, size: 18, color: textColor),
          ),
          const SizedBox(width: 8),
          Text(
            coef.toStringAsFixed(0),
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: textColor,
                  fontWeight: FontWeight.w900,
                ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: onPlus,
            child: Icon(Iconsax.add_circle, size: 18, color: textColor),
          ),
        ],
      ),
    );
  }
}

class _ModeSwitch extends StatelessWidget {
  final int index;
  final List<String> labels;
  final ValueChanged<int> onChanged;

  const _ModeSwitch({
    required this.index,
    required this.labels,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;
    final bg = Colors.white.withValues(alpha: b == Brightness.dark ? 0.06 : 0.50);
    final border = Colors.white.withValues(alpha: b == Brightness.dark ? 0.14 : 0.22);
    final active = b == Brightness.dark ? AppPalette.glowBlue : AppPalette.royalBlue;
    final text = b == Brightness.dark ? AppPalette.white : AppPalette.deepNavy;

    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: bg,
          border: Border.all(color: border),
        ),
        child: Row(
          children: List.generate(labels.length, (i) {
            final selected = i == index;
            return Expanded(
              child: GestureDetector(
                onTap: () => onChanged(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 240),
                  curve: Curves.easeOutCubic,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: selected ? active.withValues(alpha: 0.18) : Colors.transparent,
                  ),
                  child: Center(
                    child: Text(
                      labels[i],
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: selected ? text : Colors.white.withValues(alpha: b == Brightness.dark ? 0.70 : 0.75),
                            fontWeight: FontWeight.w900,
                          ),
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _WeightSlider extends StatelessWidget {
  final String label;
  final double value; // 0..1
  final Color active;
  final ValueChanged<double> onChanged;

  const _WeightSlider({
    required this.label,
    required this.value,
    required this.active,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;
    final textColor = b == Brightness.dark ? AppPalette.white : AppPalette.deepNavy;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: textColor,
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const Spacer(),
            Text(
              '${(value * 100).round()}%',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: Colors.white.withValues(alpha: b == Brightness.dark ? 0.72 : 0.72),
                    fontWeight: FontWeight.w800,
                  ),
            ),
          ],
        ),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: active,
            inactiveTrackColor: Colors.white.withValues(alpha: b == Brightness.dark ? 0.10 : 0.20),
            thumbColor: b == Brightness.dark ? AppPalette.white : AppPalette.deepNavy,
          ),
          child: Slider(
            min: 0,
            max: 1,
            value: value.clamp(0.0, 1.0),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}

class _LoadingList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 6,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) => const ShimmerLoading(height: 96),
    );
  }
}

List<Matiere> _templates(StudyLevel level, String filiereId) {
  if (level == StudyLevel.universite) {
    return const [
      Matiere(nom: 'Analyse', coefficient: 2),
      Matiere(nom: 'Algèbre', coefficient: 2),
      Matiere(nom: 'Physique', coefficient: 2),
      Matiere(nom: 'Informatique', coefficient: 2),
      Matiere(nom: 'Langues', coefficient: 1),
    ];
  }

  switch (filiereId) {
    case 'pc':
      return const [
        Matiere(nom: 'Mathématiques', coefficient: 7),
        Matiere(nom: 'Physique-Chimie', coefficient: 7),
        Matiere(nom: 'SVT', coefficient: 2),
        Matiere(nom: 'Français', coefficient: 2),
        Matiere(nom: 'Anglais', coefficient: 2),
        Matiere(nom: 'Philosophie', coefficient: 2),
      ];
    case 'svt':
      return const [
        Matiere(nom: 'SVT', coefficient: 7),
        Matiere(nom: 'Mathématiques', coefficient: 5),
        Matiere(nom: 'Physique-Chimie', coefficient: 5),
        Matiere(nom: 'Français', coefficient: 2),
        Matiere(nom: 'Anglais', coefficient: 2),
        Matiere(nom: 'Philosophie', coefficient: 2),
      ];
    case 'eco':
      return const [
        Matiere(nom: 'Mathématiques', coefficient: 3),
        Matiere(nom: 'Économie Générale', coefficient: 4),
        Matiere(nom: 'Comptabilité', coefficient: 4),
        Matiere(nom: 'Histoire-Géo', coefficient: 2),
        Matiere(nom: 'Français', coefficient: 2),
        Matiere(nom: 'Anglais', coefficient: 2),
        Matiere(nom: 'Philosophie', coefficient: 2),
      ];
    case 'lettres':
      return const [
        Matiere(nom: 'Arabe', coefficient: 4),
        Matiere(nom: 'Français', coefficient: 4),
        Matiere(nom: 'Histoire-Géo', coefficient: 3),
        Matiere(nom: 'Philosophie', coefficient: 3),
        Matiere(nom: 'Anglais', coefficient: 2),
        Matiere(nom: 'Éducation Islamique', coefficient: 2),
      ];
    case 'tech':
      return const [
        Matiere(nom: 'Mathématiques', coefficient: 4),
        Matiere(nom: 'Physique', coefficient: 4),
        Matiere(nom: 'Technologie', coefficient: 5),
        Matiere(nom: 'Français', coefficient: 2),
        Matiere(nom: 'Anglais', coefficient: 2),
        Matiere(nom: 'Philosophie', coefficient: 2),
      ];
    case 'sm':
    default:
      return const [
        Matiere(nom: 'Mathématiques', coefficient: 7),
        Matiere(nom: 'Physique-Chimie', coefficient: 5),
        Matiere(nom: 'SVT', coefficient: 3),
        Matiere(nom: 'Français', coefficient: 2),
        Matiere(nom: 'Anglais', coefficient: 2),
        Matiere(nom: 'Philosophie', coefficient: 2),
      ];
  }
}
