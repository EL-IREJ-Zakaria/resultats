import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/student.dart';
import '../models/grade.dart';
import '../models/notification.dart';

class AppProvider with ChangeNotifier {
  Student? _currentStudent;
  List<Grade> _grades = [];
  List<AppNotification> _notifications = [];
  bool _isAuthenticated = false;

  Student? get currentStudent => _currentStudent;
  List<Grade> get grades => _grades;
  List<AppNotification> get notifications => _notifications;
  bool get isAuthenticated => _isAuthenticated;

  Future<void> initialize() async {
    await loadUserData();
    _loadDummyData();
  }

  void _loadDummyData() {
    _currentStudent = Student(
      id: '1',
      fullName: 'John Scholar',
      email: 'john.scholar@email.com',
      academicLevel: 'University - Year 2',
      gpa: 3.8,
      academicScore: 16.4,
      progressPercentage: 78.5,
    );

    _grades = [
      Grade(
        id: '1',
        subjectId: 's1',
        subjectName: 'Mathematics',
        score: 18.5,
        maxScore: 20,
        semester: 'S1',
        date: DateTime.now().subtract(const Duration(days: 30)),
      ),
      Grade(
        id: '2',
        subjectId: 's2',
        subjectName: 'Physics',
        score: 16.0,
        maxScore: 20,
        semester: 'S1',
        date: DateTime.now().subtract(const Duration(days: 25)),
      ),
      Grade(
        id: '3',
        subjectId: 's3',
        subjectName: 'Computer Science',
        score: 19.0,
        maxScore: 20,
        semester: 'S1',
        date: DateTime.now().subtract(const Duration(days: 20)),
      ),
      Grade(
        id: '4',
        subjectId: 's4',
        subjectName: 'English',
        score: 15.5,
        maxScore: 20,
        semester: 'S1',
        date: DateTime.now().subtract(const Duration(days: 15)),
      ),
    ];

    _notifications = [
      AppNotification(
        id: '1',
        title: 'New Grade Available',
        message: 'Your Mathematics exam result is now available',
        type: 'grade',
        date: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      AppNotification(
        id: '2',
        title: 'Exam Reminder',
        message: 'Physics exam scheduled for tomorrow at 9:00 AM',
        type: 'exam',
        date: DateTime.now().subtract(const Duration(hours: 5)),
      ),
      AppNotification(
        id: '3',
        title: 'Assignment Deadline',
        message: 'Computer Science assignment due in 3 days',
        type: 'assignment',
        date: DateTime.now().subtract(const Duration(days: 1)),
      ),
    ];

    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    _isAuthenticated = true;
    await saveUserData();
    notifyListeners();
  }

  Future<void> logout() async {
    _isAuthenticated = false;
    _currentStudent = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    notifyListeners();
  }

  Future<void> saveUserData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isAuthenticated', _isAuthenticated);
    if (_currentStudent != null) {
      await prefs.setString('student', json.encode(_currentStudent!.toJson()));
    }
  }

  Future<void> loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    _isAuthenticated = prefs.getBool('isAuthenticated') ?? false;
    final studentData = prefs.getString('student');
    if (studentData != null) {
      _currentStudent = Student.fromJson(json.decode(studentData));
    }
    notifyListeners();
  }
}
