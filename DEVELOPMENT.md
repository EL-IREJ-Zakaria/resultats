# Development Guide - Scholar Path

## 🛠️ Setup and Installation

### Prerequisites
```bash
# Verify Flutter installation
flutter doctor

# Expected: Flutter 3.10.8 or higher
```

### First Time Setup
```bash
# Navigate to project
cd resultats

# Get dependencies
flutter pub get

# Run app
flutter run
```

### Run on Specific Device
```bash
# List devices
flutter devices

# Run on specific device
flutter run -d <device-id>
```

## 🏗️ Architecture Overview

### Clean Architecture Layers

```
Presentation Layer (UI)
    ↓
Provider Layer (State Management)
    ↓
Model Layer (Data Classes)
```

### Folder Structure Explained

```
lib/
├── core/                      # Shared utilities
│   ├── constants/            # App-wide constants
│   ├── theme/                # Theme configuration
│   └── utils/                # Helper functions
│
├── features/                  # Feature modules (screens)
│   ├── auth/                 # Authentication feature
│   │   ├── data/            # Data sources (future: API calls)
│   │   └── presentation/    # UI screens
│   │
│   ├── home/                 # Home/Dashboard feature
│   ├── statistics/           # Statistics feature
│   ├── notifications/        # Notifications feature
│   └── profile/              # Profile feature
│
├── models/                    # Data models
├── providers/                 # State management
├── widgets/                   # Reusable UI components
└── main.dart                  # App entry point
```

## 📝 Adding New Features

### 1. Creating a New Screen

```dart
// 1. Create screen file in appropriate feature folder
// lib/features/your_feature/presentation/your_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class YourScreen extends StatelessWidget {
  const YourScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your Screen')),
      body: Container(),
    );
  }
}

// 2. Register route in main.dart
routes: {
  '/your-screen': (context) => const YourScreen(),
}

// 3. Navigate to screen
Navigator.pushNamed(context, '/your-screen');
```

### 2. Adding New Model

```dart
// lib/models/your_model.dart

class YourModel {
  final String id;
  final String name;

  YourModel({
    required this.id,
    required this.name,
  });

  // Serialization
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }

  // Deserialization
  factory YourModel.fromJson(Map<String, dynamic> json) {
    return YourModel(
      id: json['id'],
      name: json['name'],
    );
  }
}
```

### 3. Adding State to Provider

```dart
// In lib/providers/app_provider.dart

// 1. Add private variable
List<YourModel> _yourData = [];

// 2. Add getter
List<YourModel> get yourData => _yourData;

// 3. Add method to update
void updateYourData(List<YourModel> data) {
  _yourData = data;
  notifyListeners(); // Rebuild listening widgets
}

// 4. Use in widget
Consumer<AppProvider>(
  builder: (context, provider, child) {
    return Text('Count: ${provider.yourData.length}');
  },
)
```

### 4. Creating Reusable Widget

```dart
// lib/widgets/your_widget.dart

import 'package:flutter/material.dart';

class YourWidget extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;

  const YourWidget({
    super.key,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Text(title),
    );
  }
}

// Usage
YourWidget(
  title: 'Hello',
  onTap: () => print('Tapped'),
)
```

## 🎨 Styling Guide

### Using App Colors

```dart
import 'package:resultats/core/constants/app_colors.dart';

// Direct color usage
Container(color: AppColors.primary)

// Gradient usage
Container(
  decoration: BoxDecoration(
    gradient: AppColors.primaryGradient,
  ),
)
```

### Creating Glassmorphic Cards

```dart
import 'package:resultats/widgets/glassmorphic_card.dart';

GlassmorphicCard(
  width: 200,
  height: 100,
  padding: const EdgeInsets.all(20),
  child: Text('Content'),
)
```

### Adding Animations

```dart
import 'package:animate_do/animate_do.dart';

// Fade in
FadeIn(
  duration: const Duration(milliseconds: 500),
  child: YourWidget(),
)

// Fade in from top
FadeInDown(
  delay: const Duration(milliseconds: 200),
  child: YourWidget(),
)

// Fade in from bottom
FadeInUp(
  delay: const Duration(milliseconds: 300),
  child: YourWidget(),
)
```

## 💾 Data Persistence

### Saving Data

```dart
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

// Save string
final prefs = await SharedPreferences.getInstance();
await prefs.setString('key', 'value');

// Save object (as JSON string)
await prefs.setString('object', json.encode(object.toJson()));

// Save primitive types
await prefs.setInt('count', 5);
await prefs.setBool('flag', true);
await prefs.setDouble('score', 3.8);
```

### Loading Data

```dart
// Load string
final prefs = await SharedPreferences.getInstance();
final value = prefs.getString('key') ?? 'default';

// Load object
final jsonString = prefs.getString('object');
if (jsonString != null) {
  final object = YourModel.fromJson(json.decode(jsonString));
}

// Load primitive types
final count = prefs.getInt('count') ?? 0;
final flag = prefs.getBool('flag') ?? false;
final score = prefs.getDouble('score') ?? 0.0;
```

## 📊 Adding Charts

### Line Chart Example

```dart
import 'package:fl_chart/fl_chart.dart';

LineChart(
  LineChartData(
    lineBarsData: [
      LineChartBarData(
        spots: [
          FlSpot(0, 3.0),
          FlSpot(1, 3.2),
          FlSpot(2, 3.5),
        ],
        isCurved: true,
        color: AppColors.primary,
        barWidth: 3,
      ),
    ],
  ),
)
```

### Bar Chart Example

```dart
BarChart(
  BarChartData(
    barGroups: [
      BarChartGroupData(
        x: 0,
        barRods: [
          BarChartRodData(
            toY: 8,
            color: AppColors.accent,
          ),
        ],
      ),
    ],
  ),
)
```

## 🧪 Testing

### Unit Test Example

```dart
// test/models/student_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:resultats/models/student.dart';

void main() {
  test('Student serialization', () {
    final student = Student(
      id: '1',
      fullName: 'Test Student',
      email: 'test@example.com',
      academicLevel: 'Year 1',
      gpa: 3.8,
      academicScore: 16.0,
      progressPercentage: 75.0,
    );

    final json = student.toJson();
    final restored = Student.fromJson(json);

    expect(restored.fullName, 'Test Student');
    expect(restored.gpa, 3.8);
  });
}
```

### Widget Test Example

```dart
// test/widgets/home_screen_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:resultats/features/home/presentation/home_screen.dart';
import 'package:resultats/providers/app_provider.dart';

void main() {
  testWidgets('Home screen displays welcome message', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider(
          create: (_) => AppProvider()..initialize(),
          child: const HomeScreen(),
        ),
      ),
    );

    expect(find.text('Welcome, Scholar'), findsOneWidget);
  });
}
```

## 🚀 Deployment

### Android Release Build

```bash
# Build APK
flutter build apk --release

# Build App Bundle (for Play Store)
flutter build appbundle --release

# Output location:
# build/app/outputs/flutter-apk/app-release.apk
# build/app/outputs/bundle/release/app-release.aab
```

### iOS Release Build

```bash
# Build iOS app
flutter build ios --release

# Output location:
# build/ios/iphoneos/Runner.app
```

## 🐛 Debugging

### Print Debugging

```dart
print('Debug message: $variable');
debugPrint('Debug message with timestamp');
```

### Flutter DevTools

```bash
# Open DevTools
flutter pub global activate devtools
flutter pub global run devtools

# Run app in debug mode
flutter run --debug
```

### Common Issues

**Issue**: Hot reload not working
```bash
# Solution: Hot restart
Press 'R' in terminal or click restart button
```

**Issue**: Provider not updating
```dart
// Solution: Call notifyListeners()
void updateData() {
  _data = newData;
  notifyListeners(); // Don't forget this!
}
```

**Issue**: Build errors after adding dependency
```bash
# Solution: Clean and rebuild
flutter clean
flutter pub get
flutter run
```

## 📱 Performance Optimization

### Reduce Widget Rebuilds

```dart
// Use const constructors
const Text('Static text')

// Use Consumer for specific widgets only
Consumer<AppProvider>(
  builder: (context, provider, child) {
    return Text(provider.data); // Only rebuilds this
  },
)

// Extract static widgets as child
Consumer<AppProvider>(
  builder: (context, provider, child) {
    return Column(
      children: [
        Text(provider.data),
        child!, // Static widget, won't rebuild
      ],
    );
  },
  child: const StaticWidget(), // Defined once
)
```

### Optimize Images

```dart
// Use cached network images
import 'package:cached_network_image/cached_network_image.dart';

CachedNetworkImage(
  imageUrl: url,
  placeholder: (context, url) => CircularProgressIndicator(),
)

// Optimize asset images
Image.asset(
  'assets/image.png',
  cacheWidth: 200, // Resize on load
)
```

## 🔐 Security Best Practices

### 1. Never Commit Secrets

```dart
// ❌ Bad
const apiKey = 'sk_live_123456789';

// ✅ Good - Use environment variables
const apiKey = String.fromEnvironment('API_KEY');
```

### 2. Validate User Input

```dart
// Email validation
bool isValidEmail(String email) {
  return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
      .hasMatch(email);
}

// Sanitize input
String sanitize(String input) {
  return input.trim().replaceAll(RegExp(r'[<>]'), '');
}
```

### 3. Secure Storage

```bash
# For sensitive data, use flutter_secure_storage
flutter pub add flutter_secure_storage

# Usage
final storage = FlutterSecureStorage();
await storage.write(key: 'token', value: token);
```

## 📚 Useful Resources

### Flutter Documentation
- [Flutter Docs](https://docs.flutter.dev/)
- [Dart Language](https://dart.dev/)
- [Material Design](https://m3.material.io/)

### Packages Used
- [Provider](https://pub.dev/packages/provider)
- [SharedPreferences](https://pub.dev/packages/shared_preferences)
- [fl_chart](https://pub.dev/packages/fl_chart)
- [animate_do](https://pub.dev/packages/animate_do)

### Community
- [Flutter Community](https://flutter.dev/community)
- [Stack Overflow](https://stackoverflow.com/questions/tagged/flutter)
- [Flutter Discord](https://discord.gg/flutter)

## 🎯 Future Enhancements Roadmap

### Phase 1: Backend Integration
- [ ] REST API integration
- [ ] Firebase Authentication
- [ ] Cloud Firestore database
- [ ] Real-time data sync

### Phase 2: Advanced Features
- [ ] Push notifications (FCM)
- [ ] PDF export for grades
- [ ] Calendar integration
- [ ] QR code scanner
- [ ] Biometric authentication

### Phase 3: Social Features
- [ ] Student networking
- [ ] Study groups
- [ ] File sharing
- [ ] Chat messaging

### Phase 4: Analytics
- [ ] Advanced charts
- [ ] Predictive analytics
- [ ] Goal tracking
- [ ] Achievement system

### Phase 5: Internationalization
- [ ] Multi-language support
- [ ] RTL language support
- [ ] Currency/date formatting

---

Happy coding! 🚀
