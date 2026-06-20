# Quick Start Guide - Scholar Path Backend

## 🚀 Getting Started in 5 Minutes

### Step 1: Install MongoDB

**Option A - Local MongoDB:**
- Download from: https://www.mongodb.com/try/download/community
- Install and start MongoDB service

**Option B - MongoDB Atlas (Cloud - Recommended):**
1. Go to: https://www.mongodb.com/cloud/atlas
2. Create a free account
3. Create a cluster
4. Get connection string
5. Update `.env` file with your connection string

### Step 2: Install Dependencies

```bash
cd backend
npm install
```

### Step 3: Configure Environment

Edit `.env` file:
```env
PORT=5000
MONGODB_URI=mongodb://localhost:27017/scholar_path
# Or use MongoDB Atlas:
# MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/scholar_path
JWT_SECRET=change_this_to_random_string
JWT_EXPIRE=7d
NODE_ENV=development
```

### Step 4: Seed Sample Data (Optional)

```bash
node seed.js
```

This creates a demo account:
- Email: `demo@scholarpath.com`
- Password: `password123`

### Step 5: Start Server

```bash
# Development mode (auto-restart on changes)
npm run dev

# OR Production mode
npm start
```

Server runs at: `http://localhost:5000`

## ✅ Test the API

### Test 1: Health Check
```bash
curl http://localhost:5000/api/health
```

### Test 2: Login
```bash
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"demo@scholarpath.com","password":"password123"}'
```

Copy the `token` from the response.

### Test 3: Get Profile
```bash
curl http://localhost:5000/api/students/me \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

## 📱 Connect Flutter App to Backend

### Step 1: Create API Service in Flutter

Create `lib/services/api_service.dart`:
```dart
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://localhost:5000/api';
  
  // For Android Emulator use:
  // static const String baseUrl = 'http://10.0.2.2:5000/api';
  
  // For Physical Device use your computer's IP:
  // static const String baseUrl = 'http://192.168.1.X:5000/api';
  
  static String? _token;
  
  static Map<String, String> get headers => {
    'Content-Type': 'application/json',
    if (_token != null) 'Authorization': 'Bearer $_token',
  };
  
  static Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: headers,
      body: json.encode({'email': email, 'password': password}),
    );
    
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      _token = data['token'];
      return data;
    }
    throw Exception('Login failed');
  }
  
  static Future<Map<String, dynamic>> getProfile() async {
    final response = await http.get(
      Uri.parse('$baseUrl/students/me'),
      headers: headers,
    );
    
    if (response.statusCode == 200) {
      return json.decode(response.body);
    }
    throw Exception('Failed to get profile');
  }
  
  static Future<List<dynamic>> getGrades() async {
    final response = await http.get(
      Uri.parse('$baseUrl/grades'),
      headers: headers,
    );
    
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['grades'];
    }
    throw Exception('Failed to get grades');
  }
}
```

### Step 2: Add HTTP Package to Flutter

In `pubspec.yaml`:
```yaml
dependencies:
  http: ^1.1.0
```

Run:
```bash
flutter pub get
```

### Step 3: Use in Login Screen

```dart
import 'package:resultats/services/api_service.dart';

// In your login button onPressed:
try {
  final result = await ApiService.login(email, password);
  print('Login successful: ${result['student']['fullName']}');
  // Navigate to home screen
} catch (e) {
  print('Login failed: $e');
}
```

## 🔧 Troubleshooting

### MongoDB Connection Error
- Make sure MongoDB is running: `mongod`
- Check connection string in `.env`
- For Atlas, whitelist your IP address

### Port Already in Use
Change PORT in `.env` to different number (e.g., 5001)

### Cannot Connect from Flutter
- Use `10.0.2.2` for Android Emulator
- Use your computer's local IP for physical device
- Make sure firewall allows connections

## 📚 API Documentation

Full API docs in `README.md`

## 🎯 Next Steps

1. Customize student model
2. Add more grade fields
3. Implement push notifications
4. Add file upload for avatars
5. Deploy to production

## 🆘 Need Help?

- Check `README.md` for full documentation
- Import `Scholar_Path_API.postman_collection.json` into Postman
- Review model files in `models/` directory
- Check route files in `routes/` directory

Happy coding! 🚀
