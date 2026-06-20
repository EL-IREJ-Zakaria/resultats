# Scholar Path - Quick Reference Card

## 🚀 Quick Start Commands

```bash
# Run app
flutter run

# Run on specific device
flutter run -d <device-id>

# Build release
flutter build apk --release

# Clean project
flutter clean && flutter pub get

# Run tests
flutter test

# Check for issues
flutter analyze
```

## 📁 File Locations

### Screens
- Splash: `lib/features/auth/presentation/splash_screen.dart`
- Login: `lib/features/auth/presentation/login_screen.dart`
- Home: `lib/features/home/presentation/home_screen.dart`
- Statistics: `lib/features/statistics/presentation/statistics_screen.dart`
- Notifications: `lib/features/notifications/presentation/notifications_screen.dart`
- Profile: `lib/features/profile/presentation/profile_screen.dart`
- Main (Nav): `lib/features/home/presentation/main_screen.dart`

### Core
- Colors: `lib/core/constants/app_colors.dart`
- Theme: `lib/core/theme/app_theme.dart`

### Models
- Student: `lib/models/student.dart`
- Grade: `lib/models/grade.dart`
- Subject: `lib/models/subject.dart`
- Notification: `lib/models/notification.dart`

### State
- Provider: `lib/providers/app_provider.dart`

### Widgets
- Glass Card: `lib/widgets/glassmorphic_card.dart`
- Progress: `lib/widgets/circular_progress_indicator_widget.dart`

## 🎨 Colors Quick Reference

```dart
import 'package:resultats/core/constants/app_colors.dart';

AppColors.primary       // #00D4FF (Cyan)
AppColors.secondary     // #6C63FF (Purple)
AppColors.accent        // #FFD600 (Yellow)
AppColors.background    // #07142A (Dark Blue)
AppColors.cardBackground // #0F2240 (Navy)
AppColors.textPrimary   // White
AppColors.textSecondary // #B0B8C8 (Gray)

// Gradients
AppColors.primaryGradient  // Cyan to Purple
AppColors.accentGradient   // Yellow gradient
AppColors.cardGradient     // Navy gradient
```

## 🧩 Common Code Snippets

### Navigate to Screen
```dart
Navigator.pushNamed(context, '/route-name');
Navigator.pushReplacementNamed(context, '/route-name');
Navigator.pop(context);
```

### Access Provider
```dart
// Read once
final provider = Provider.of<AppProvider>(context, listen: false);

// Listen to changes
Consumer<AppProvider>(
  builder: (context, provider, child) {
    return Text(provider.currentStudent?.fullName ?? '');
  },
)
```

### Use Glassmorphic Card
```dart
GlassmorphicCard(
  width: 200,
  height: 100,
  child: Text('Content'),
)
```

### Use Circular Progress
```dart
CircularProgressIndicatorWidget(
  value: 75.0,
  size: 80,
  color: AppColors.primary,
  label: '3.8',
  subtitle: 'GPA',
)
```

### Add Animation
```dart
FadeInUp(
  delay: Duration(milliseconds: 200),
  child: YourWidget(),
)
```

## 📱 Test Login Credentials

```
Email: test@example.com
Password: 123456 (or any 6+ chars)
```

## 🔧 Common Fixes

### Hot Reload Not Working
```bash
Press 'R' in terminal or restart
```

### Build Errors
```bash
flutter clean
flutter pub get
flutter run
```

### Provider Not Updating
```dart
// Add this after data changes
notifyListeners();
```

### Import Error
```dart
// Check path is correct
import 'package:resultats/path/to/file.dart';
```

## 📊 Sample Data Access

```dart
// In any widget with Provider access
Consumer<AppProvider>(
  builder: (context, provider, child) {
    final student = provider.currentStudent;
    final grades = provider.grades;
    final notifications = provider.notifications;
    
    return Column(
      children: [
        Text('GPA: ${student?.gpa}'),
        Text('Grades: ${grades.length}'),
        Text('Alerts: ${notifications.length}'),
      ],
    );
  },
)
```

## 🎯 Navigation Routes

```dart
'/'         // Splash Screen
'/login'    // Login Screen
'/main'     // Main Screen (with tabs)
```

## 📦 Dependencies

```yaml
provider: ^6.1.2
shared_preferences: ^2.3.4
fl_chart: ^0.69.2
animate_do: ^3.3.4
glassmorphism: ^3.0.0
```

## 🎨 Gradient Examples

```dart
// Primary gradient (Cyan to Purple)
decoration: BoxDecoration(
  gradient: LinearGradient(
    colors: [Color(0xFF00D4FF), Color(0xFF6C63FF)],
  ),
)

// Accent gradient (Yellow)
decoration: BoxDecoration(
  gradient: LinearGradient(
    colors: [Color(0xFFFFD600), Color(0xFFFFB700)],
  ),
)

// Card gradient
decoration: BoxDecoration(
  gradient: LinearGradient(
    colors: [Color(0xFF0F2240), Color(0xFF1A2F50)],
  ),
)
```

## 📐 Standard Spacing

```dart
SizedBox(height: 8)   // Small
SizedBox(height: 16)  // Medium
SizedBox(height: 20)  // Large
SizedBox(height: 30)  // Extra Large

EdgeInsets.all(16)    // Card padding
EdgeInsets.all(20)    // Screen padding
EdgeInsets.all(24)    // Large padding
```

## 🎭 Animation Durations

```dart
Duration(milliseconds: 300)  // Fast transition
Duration(milliseconds: 500)  // Medium animation
Duration(milliseconds: 800)  // Slow animation
Duration(seconds: 3)         // Splash duration
```

## 🔍 Debugging

```dart
// Print debug info
print('Value: $variable');
debugPrint('Debug: $variable');

// Check provider state
print('Student: ${provider.currentStudent?.fullName}');
print('Grades count: ${provider.grades.length}');
```

## 📝 Adding New Feature Checklist

- [ ] Create model (if needed)
- [ ] Add to provider (if state needed)
- [ ] Create screen file
- [ ] Add route in main.dart
- [ ] Import dependencies
- [ ] Use GlassmorphicCard for consistency
- [ ] Add animations
- [ ] Test navigation
- [ ] Test state updates

## 🎨 UI Consistency Rules

1. Use `AppColors` constants
2. Wrap content in `GlassmorphicCard`
3. Use padding: 20px for screens
4. Border radius: 16-24px
5. Add `FadeInUp`/`FadeInDown` animations
6. Use `Consumer<AppProvider>` for dynamic data
7. Keep color scheme consistent
8. Add loading states

## 📱 Screen Template

```dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../providers/app_provider.dart';
import '../../../widgets/glassmorphic_card.dart';

class YourScreen extends StatelessWidget {
  const YourScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, child) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Text(
                'Your Title',
                style: Theme.of(context).textTheme.displayMedium,
              ),
              const SizedBox(height: 20),
              GlassmorphicCard(
                child: Text('Your content'),
              ),
            ],
          ),
        );
      },
    );
  }
}
```

## 🎯 Key Files to Modify

**Add new screen**: 
- Create in `lib/features/[feature]/presentation/`
- Register route in `lib/main.dart`

**Change theme**: 
- Modify `lib/core/theme/app_theme.dart`

**Change colors**: 
- Modify `lib/core/constants/app_colors.dart`

**Add data**: 
- Add to `lib/providers/app_provider.dart`

**Add model**: 
- Create in `lib/models/`

**Add widget**: 
- Create in `lib/widgets/`

---

**Keep this card handy for quick reference!** 📌
