class Grade {
  final String id;
  final String subjectId;
  final String subjectName;
  final double score;
  final double maxScore;
  final String semester;
  final DateTime date;

  Grade({
    required this.id,
    required this.subjectId,
    required this.subjectName,
    required this.score,
    required this.maxScore,
    required this.semester,
    required this.date,
  });

  double get percentage => (score / maxScore) * 100;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'subjectId': subjectId,
      'subjectName': subjectName,
      'score': score,
      'maxScore': maxScore,
      'semester': semester,
      'date': date.toIso8601String(),
    };
  }

  factory Grade.fromJson(Map<String, dynamic> json) {
    return Grade(
      id: json['id'],
      subjectId: json['subjectId'],
      subjectName: json['subjectName'],
      score: json['score'].toDouble(),
      maxScore: json['maxScore'].toDouble(),
      semester: json['semester'],
      date: DateTime.parse(json['date']),
    );
  }
}
