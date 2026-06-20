class Student {
  final String id;
  final String fullName;
  final String email;
  final String academicLevel;
  final String avatarUrl;
  final double gpa;
  final double academicScore;
  final double progressPercentage;

  Student({
    required this.id,
    required this.fullName,
    required this.email,
    required this.academicLevel,
    this.avatarUrl = '',
    required this.gpa,
    required this.academicScore,
    required this.progressPercentage,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullName': fullName,
      'email': email,
      'academicLevel': academicLevel,
      'avatarUrl': avatarUrl,
      'gpa': gpa,
      'academicScore': academicScore,
      'progressPercentage': progressPercentage,
    };
  }

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'],
      fullName: json['fullName'],
      email: json['email'],
      academicLevel: json['academicLevel'],
      avatarUrl: json['avatarUrl'] ?? '',
      gpa: json['gpa'].toDouble(),
      academicScore: json['academicScore'].toDouble(),
      progressPercentage: json['progressPercentage'].toDouble(),
    );
  }
}
