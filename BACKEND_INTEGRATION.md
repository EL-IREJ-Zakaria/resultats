# Backend Integration Guide

## ✅ Backend Setup Complete!

Your Scholar Path app now has a complete REST API backend with:

- ✅ User Authentication (JWT)
- ✅ Student Profile Management
- ✅ Grade Management
- ✅ Notifications System
- ✅ Statistics & Analytics
- ✅ MongoDB Database
- ✅ Flutter API Service

## 📁 What Was Created

### Backend Files (in `/backend` folder)
```
backend/
├── models/              # Database models
│   ├── Student.js       # Student model with auth
│   ├── Grade.js         # Grade model
│   └── Notification.js  # Notification model
├── routes/              # API routes
│   ├── auth.js          # Login, Register, Forgot Password
│   ├── students.js      # Profile management
│   ├── grades.js        # Grade CRUD operations
│   └── notifications.js # Notification management
├── middleware/
│   └── auth.js          # JWT authentication
├── server.js            # Main server file
├── seed.js              # Sample data generator
├── .env                 # Environment configuration
├── package.json         # Dependencies
└── README.md            # Full API documentation
```

### Flutter Files (in `/lib` folder)
```
lib/
└── services/
    └── api_service.dart # Complete API integration
```

## 🚀 How to Start the Backend

### Step 1: Install Node.js
Download from: https://nodejs.org (Choose LTS version)

### Step 2: Install MongoDB

**Option A - MongoDB Atlas (Cloud - Easiest):**
1. Go to: https://www.mongodb.com/cloud/atlas
2. Create FREE account
3. Create a cluster
4. Click "Connect" → "Connect your application"
5. Copy connection string
6. Update `backend/.env` file:
```env
MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/scholar_path
```

**Option B - Local MongoDB:**
- Download: https://www.mongodb.com/try/download/community
- Install and start MongoDB

### Step 3: Install Backend Dependencies

Open terminal in project root:
```bash
cd backend
npm install
```

### Step 4: Start Backend Server

```bash
# Start in development mode (auto-restart)
npm run dev

# Or start normally
npm start
```

You should see:
```
✅ MongoDB Connected
🚀 Server running on port 5000
```

### Step 5: Seed Sample Data (Optional)

```bash
node seed.js
```

This creates demo account:
- Email: `demo@scholarpath.com`
- Password: `password123`

## 📱 Connect Flutter to Backend

### Step 1: Update API Base URL

Edit `lib/services/api_service.dart`:

```dart
// Line 9 - Change baseUrl based on your setup:

// For Android Emulator:
static const String baseUrl = 'http://10.0.2.2:5000/api';

// For iOS Simulator:
static const String baseUrl = 'http://localhost:5000/api';

// For Physical Device (find your IP):
static const String baseUrl = 'http://192.168.1.X:5000/api';
```

**Find Your IP Address:**
- Windows: Open CMD → Type `ipconfig` → Look for "IPv4 Address"
- Mac/Linux: Open Terminal → Type `ifconfig` → Look for "inet"

### Step 2: Install Flutter Packages

```bash
flutter pub get
```

### Step 3: Update Login Screen to Use API

Example modification for `login_screen.dart`:

```dart
import 'package:resultats/services/api_service.dart';

// Inside your login button onPressed:
try {
  final result = await ApiService.login(
    email: emailController.text,
    password: passwordController.text,
  );
  
  // Save token for future requests
  // ApiService already handles this automatically
  
  // Navigate to home
  Navigator.pushReplacementNamed(context, '/main');
  
  print('Logged in as: ${result['student']['fullName']}');
} catch (e) {
  // Show error
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('Login failed: $e')),
  );
}
```

## 🔌 API Usage Examples

### 1. Login
```dart
final result = await ApiService.login(
  email: 'demo@scholarpath.com',
  password: 'password123',
);
```

### 2. Register
```dart
final result = await ApiService.register(
  fullName: 'John Doe',
  email: 'john@example.com',
  password: 'password123',
  academicLevel: 'Lycée',
);
```

### 3. Get Profile
```dart
final profile = await ApiService.getProfile();
print(profile['student']['fullName']);
```

### 4. Get Grades
```dart
final grades = await ApiService.getGrades();
// With filters:
final lyceeGrades = await ApiService.getGrades(category: 'Lycée');
```

### 5. Create Grade
```dart
await ApiService.createGrade(
  subjectName: 'Mathematics',
  score: 18.5,
  semester: '1',
  year: '2024',
  category: 'Lycée',
);
```

### 6. Get Notifications
```dart
final notifications = await ApiService.getNotifications();
// Unread only:
final unread = await ApiService.getNotifications(isRead: false);
```

### 7. Get Statistics
```dart
final stats = await ApiService.getStatistics();
print('GPA: ${stats['statistics']['gpa']}');
```

## 🧪 Test the Backend

### Test with Browser
Visit: http://localhost:5000/api/health

Should return:
```json
{"status":"OK","message":"Scholar Path API is running"}
```

### Test with Postman
1. Import: `backend/Scholar_Path_API.postman_collection.json`
2. Test all endpoints
3. Copy token from login response
4. Use token in protected routes

### Test with curl
```bash
# Health check
curl http://localhost:5000/api/health

# Login
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"demo@scholarpath.com","password":"password123"}'
```

## 🔐 Important Security Notes

1. **Change JWT Secret**: Update `JWT_SECRET` in `.env` before production
2. **Never Commit `.env`**: Already in `.gitignore`
3. **Use HTTPS**: In production, always use HTTPS
4. **Validate Input**: Backend already validates all inputs

## 🌐 Deploy Backend (Optional)

### Deploy to Heroku (Free tier available)
```bash
# Install Heroku CLI
# https://devcenter.heroku.com/articles/heroku-cli

cd backend
heroku login
heroku create scholar-path-api
heroku config:set MONGODB_URI=your_mongodb_uri
heroku config:set JWT_SECRET=your_secret
git add .
git commit -m "Deploy backend"
git push heroku main
```

### Deploy to Railway (Easy & Free)
```bash
# Install Railway CLI
# https://docs.railway.app/develop/cli

cd backend
railway login
railway init
railway up
```

Update Flutter baseUrl to deployed URL:
```dart
static const String baseUrl = 'https://your-app.herokuapp.com/api';
```

## 🐛 Troubleshooting

### Backend won't start
- Check MongoDB is running
- Verify `.env` file exists
- Run `npm install` again

### Flutter can't connect
- Check baseUrl is correct for your platform
- Make sure backend is running
- For physical device, ensure same WiFi network
- Check firewall settings

### MongoDB connection error
- For Atlas: Whitelist IP (0.0.0.0/0 for testing)
- For local: Ensure MongoDB service is running
- Check connection string format

### Token expired
- Login again to get new token
- Token expires after 7 days (configurable in .env)

## 📖 Full Documentation

- **Backend API**: See `backend/README.md`
- **Quick Start**: See `backend/QUICK_START.md`
- **API Collection**: Import `backend/Scholar_Path_API.postman_collection.json`

## 🎯 Next Steps

1. ✅ Start backend server
2. ✅ Test with Postman or browser
3. ✅ Update Flutter API baseUrl
4. ✅ Run `flutter pub get`
5. ✅ Modify login/register screens to use API
6. ✅ Test Flutter app with backend

## 💡 Tips

- Use `npm run dev` during development (auto-restart)
- Check backend console for error messages
- Use Postman to test endpoints first
- Keep backend terminal open while developing

## 📞 Support

Check these files for more help:
- `backend/README.md` - Full API documentation
- `backend/QUICK_START.md` - Quick setup guide
- `backend/routes/*.js` - See route implementations
- `lib/services/api_service.dart` - Flutter API service

---

Your backend is ready! 🚀 Start the server and connect your Flutter app!
