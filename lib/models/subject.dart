class Subject {
  final String id;
  final String name;
  final String code;
  final int credits;
  final String teacher;

  Subject({
    required this.id,
    required this.name,
    required this.code,
    required this.credits,
    required this.teacher,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'code': code,
      'credits': credits,
      'teacher': teacher,
    };
  }

  factory Subject.fromJson(Map<String, dynamic> json) {
    return Subject(
      id: json['id'],
      name: json['name'],
      code: json['code'],
      credits: json['credits'],
      teacher: json['teacher'],
    );
  }
}
