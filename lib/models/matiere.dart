/// A school/university subject (matière) with an optional grade (note).
///
/// Notes in Morocco are usually over 20.
class Matiere {
  final String nom;
  final double coefficient;
  final double? note;

  const Matiere({
    required this.nom,
    required this.coefficient,
    this.note,
  });

  bool get hasNote => note != null;

  Matiere copyWith({
    String? nom,
    double? coefficient,
    double? note,
    bool clearNote = false,
  }) {
    return Matiere(
      nom: nom ?? this.nom,
      coefficient: coefficient ?? this.coefficient,
      note: clearNote ? null : (note ?? this.note),
    );
  }
}

