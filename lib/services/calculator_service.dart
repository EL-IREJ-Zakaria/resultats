import 'dart:math' as math;

import '../models/matiere.dart';

/// Pure offline calculations used by the app (no DB, no API).
class CalculatorService {
  const CalculatorService();

  /// Weighted average:
  /// Σ(note * coefficient) / Σ(coefficient)
  ///
  /// - Notes are clamped to [0..maxNote].
  /// - Subjects without a note are ignored.
  double calculateAverage(
    List<Matiere> matieres, {
    double maxNote = 20,
  }) {
    double sum = 0;
    double coefSum = 0;

    for (final m in matieres) {
      final note = m.note;
      if (note == null) continue;
      final coef = m.coefficient <= 0 ? 0 : m.coefficient;
      if (coef == 0) continue;
      sum += _clamp(note, 0, maxNote) * coef;
      coefSum += coef;
    }

    if (coefSum == 0) return 0;
    return sum / coefSum;
  }

  /// Moroccan-style mentions (common thresholds).
  String calculateMention(double average) {
    if (average >= 16) return 'Très Bien';
    if (average >= 14) return 'Bien';
    if (average >= 12) return 'Assez Bien';
    if (average >= 10) return 'Passable';
    return 'Non Admis';
  }

  /// BAC simulation (defaults are commonly used weights in Morocco):
  /// - National: 75%
  /// - Regional: 25%
  BacResult simulateBac({
    required double nationalAverage,
    required double regionalAverage,
    double nationalWeight = 0.75,
    double regionalWeight = 0.25,
    double maxNote = 20,
  }) {
    final totalWeight = math.max(0, nationalWeight) + math.max(0, regionalWeight);
    if (totalWeight == 0) {
      return BacResult(
        finalAverage: 0,
        mention: calculateMention(0),
        pass: false,
      );
    }

    final wNat = math.max(0, nationalWeight) / totalWeight;
    final wReg = math.max(0, regionalWeight) / totalWeight;

    final finalAverage = (_clamp(nationalAverage, 0, maxNote) * wNat) +
        (_clamp(regionalAverage, 0, maxNote) * wReg);

    return BacResult(
      finalAverage: finalAverage,
      mention: calculateMention(finalAverage),
      pass: finalAverage >= 10,
    );
  }

  /// Compute the required National average to reach [targetAverage],
  /// given [regionalAverage] and the same weights as [simulateBac].
  double requiredNationalForTarget({
    required double targetAverage,
    required double regionalAverage,
    double nationalWeight = 0.75,
    double regionalWeight = 0.25,
    double maxNote = 20,
  }) {
    final totalWeight = math.max(0, nationalWeight) + math.max(0, regionalWeight);
    if (totalWeight == 0) return maxNote;

    final wNat = math.max(0, nationalWeight) / totalWeight;
    final wReg = math.max(0, regionalWeight) / totalWeight;

    if (wNat == 0) return maxNote;

    final required = (targetAverage - (_clamp(regionalAverage, 0, maxNote) * wReg)) / wNat;
    return _clamp(required, 0, maxNote);
  }

  double _clamp(double v, double min, double max) => v.clamp(min, max).toDouble();
}

class BacResult {
  final double finalAverage;
  final String mention;
  final bool pass;

  const BacResult({
    required this.finalAverage,
    required this.mention,
    required this.pass,
  });
}

