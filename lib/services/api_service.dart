import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Change this based on your setup:
  // For local development: http://localhost:5000/api
  // For Android Emulator: http://10.0.2.2:5000/api
  // For iOS Simulator: http://localhost:5000/api
  // For Physical Device: http://YOUR_COMPUTER_IP:5000/api (e.g., http://192.168.1.5:5000/api)
  static const String baseUrl = 'http://localhost:5000/api';
  
  static String? _token;
  
  static Map<String, String> get _headers => {
    'Content-Type': 'application/json',
    if (_token != null) 'Authorization': 'Bearer $_token',
  };
  
  // Set token (call after login/register)
  static void setToken(String token) {
    _token = token;
  }
  
  // Clear token (call on logout)
  static void clearToken() {
    _token = null;
  }
  
  // Auth APIs
  
  static Future<Map<String, dynamic>> register({
    required String fullName,
    required String email,
    required String password,
    String academicLevel = 'Lycée',
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/register'),
        headers: _headers,
        body: json.encode({
          'fullName': fullName,
          'email': email,
          'password': password,
          'academicLevel': academicLevel,
        }),
      );
      
      final data = json.decode(response.body);
      
      if (response.statusCode == 201) {
        _token = data['token'];
        return data;
      } else {
        throw Exception(data['message'] ?? 'Registration failed');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
  
  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/login'),
        headers: _headers,
        body: json.encode({
          'email': email,
          'password': password,
        }),
      );
      
      final data = json.decode(response.body);
      
      if (response.statusCode == 200) {
        _token = data['token'];
        return data;
      } else {
        throw Exception(data['message'] ?? 'Login failed');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
  
  static Future<Map<String, dynamic>> forgotPassword({
    required String email,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/forgot-password'),
        headers: _headers,
        body: json.encode({'email': email}),
      );
      
      final data = json.decode(response.body);
      
      if (response.statusCode == 200) {
        return data;
      } else {
        throw Exception(data['message'] ?? 'Request failed');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
  
  // Student APIs
  
  static Future<Map<String, dynamic>> getProfile() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/students/me'),
        headers: _headers,
      );
      
      final data = json.decode(response.body);
      
      if (response.statusCode == 200) {
        return data;
      } else {
        throw Exception(data['message'] ?? 'Failed to get profile');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
  
  static Future<Map<String, dynamic>> updateProfile({
    String? fullName,
    String? academicLevel,
    double? gpa,
    double? academicScore,
  }) async {
    try {
      final body = <String, dynamic>{};
      if (fullName != null) body['fullName'] = fullName;
      if (academicLevel != null) body['academicLevel'] = academicLevel;
      if (gpa != null) body['gpa'] = gpa;
      if (academicScore != null) body['academicScore'] = academicScore;
      
      final response = await http.put(
        Uri.parse('$baseUrl/students/me'),
        headers: _headers,
        body: json.encode(body),
      );
      
      final data = json.decode(response.body);
      
      if (response.statusCode == 200) {
        return data;
      } else {
        throw Exception(data['message'] ?? 'Failed to update profile');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
  
  static Future<Map<String, dynamic>> getStatistics() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/students/me/statistics'),
        headers: _headers,
      );
      
      final data = json.decode(response.body);
      
      if (response.statusCode == 200) {
        return data;
      } else {
        throw Exception(data['message'] ?? 'Failed to get statistics');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
  
  // Grade APIs
  
  static Future<List<dynamic>> getGrades({
    String? category,
    String? semester,
    String? year,
  }) async {
    try {
      var uri = Uri.parse('$baseUrl/grades');
      
      final queryParams = <String, String>{};
      if (category != null) queryParams['category'] = category;
      if (semester != null) queryParams['semester'] = semester;
      if (year != null) queryParams['year'] = year;
      
      if (queryParams.isNotEmpty) {
        uri = uri.replace(queryParameters: queryParams);
      }
      
      final response = await http.get(uri, headers: _headers);
      
      final data = json.decode(response.body);
      
      if (response.statusCode == 200) {
        return data['grades'];
      } else {
        throw Exception(data['message'] ?? 'Failed to get grades');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
  
  static Future<Map<String, dynamic>> createGrade({
    required String subjectName,
    required double score,
    required String semester,
    required String year,
    required String category,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/grades'),
        headers: _headers,
        body: json.encode({
          'subjectName': subjectName,
          'score': score,
          'semester': semester,
          'year': year,
          'category': category,
        }),
      );
      
      final data = json.decode(response.body);
      
      if (response.statusCode == 201) {
        return data;
      } else {
        throw Exception(data['message'] ?? 'Failed to create grade');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
  
  static Future<Map<String, dynamic>> deleteGrade(String gradeId) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/grades/$gradeId'),
        headers: _headers,
      );
      
      final data = json.decode(response.body);
      
      if (response.statusCode == 200) {
        return data;
      } else {
        throw Exception(data['message'] ?? 'Failed to delete grade');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
  
  // Notification APIs
  
  static Future<List<dynamic>> getNotifications({
    bool? isRead,
    String? type,
  }) async {
    try {
      var uri = Uri.parse('$baseUrl/notifications');
      
      final queryParams = <String, String>{};
      if (isRead != null) queryParams['isRead'] = isRead.toString();
      if (type != null) queryParams['type'] = type;
      
      if (queryParams.isNotEmpty) {
        uri = uri.replace(queryParameters: queryParams);
      }
      
      final response = await http.get(uri, headers: _headers);
      
      final data = json.decode(response.body);
      
      if (response.statusCode == 200) {
        return data['notifications'];
      } else {
        throw Exception(data['message'] ?? 'Failed to get notifications');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
  
  static Future<Map<String, dynamic>> markNotificationAsRead(String notificationId) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/notifications/$notificationId/read'),
        headers: _headers,
      );
      
      final data = json.decode(response.body);
      
      if (response.statusCode == 200) {
        return data;
      } else {
        throw Exception(data['message'] ?? 'Failed to mark as read');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
  
  static Future<Map<String, dynamic>> markAllNotificationsAsRead() async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/notifications/read/all'),
        headers: _headers,
      );
      
      final data = json.decode(response.body);
      
      if (response.statusCode == 200) {
        return data;
      } else {
        throw Exception(data['message'] ?? 'Failed to mark all as read');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
  
  static Future<int> getUnreadNotificationCount() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/notifications/unread/count'),
        headers: _headers,
      );
      
      final data = json.decode(response.body);
      
      if (response.statusCode == 200) {
        return data['count'];
      } else {
        throw Exception(data['message'] ?? 'Failed to get unread count');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}
