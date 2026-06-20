# Scholar Path

A modern educational mobile application built with Flutter that helps students manage and track their academic journey from high school to university.

## Features

### Authentication
- Login with email/password validation
- Forgot password functionality
- Secure session management with SharedPreferences

### Home Screen
- Welcome section with personalized greeting
- Large circular glassmorphic cards for:
  - High School (Lycée) - Academic information and grades
  - University - University records and GPA tracking
  - Statistics - Academic analytics and reports
- Current Trajectory section with circular progress indicators showing:
  - GPA
  - Academic Score
  - Progress Percentage

### Statistics Screen
- GPA Evolution line chart
- Subject performance with visual progress bars
- Beautiful animated charts using fl_chart

### Notifications Screen
- Academic updates
- Exam reminders
- Assignment deadlines
- New results notifications
- Time-based formatting (minutes, hours, days ago)

### Profile Screen
- User avatar and information
- Academic level display
- GPA and academic score
- Settings management
- Logout functionality

## Technology Stack

- **Framework**: Flutter (latest stable version)
- **Language**: Dart
- **Architecture**: Clean Architecture
- **State Management**: Provider
- **UI Design**: Material 3
- **Local Storage**: SharedPreferences
- **Charts**: fl_chart
- **Animations**: animate_do
- **UI Effects**: Glassmorphism

## Design

### Visual Style
- Futuristic Glassmorphism
- Dark Space Theme
- Cosmic/Neon UI
- Premium Mobile App Design
- Smooth 60fps Animations
- Rounded Components
- Gradient Backgrounds
- Floating Cards
- Soft Shadows

### Color Palette
- **Primary**: #00D4FF (Cyan)
- **Secondary**: #6C63FF (Purple)
- **Accent**: #FFD600 (Yellow)
- **Background**: #07142A (Dark Blue)
- **Cards**: #0F2240 (Navy)
- **Text**: White

## Project Structure

```
lib/
├── core/
│   ├── constants/
│   │   └── app_colors.dart
│   ├── theme/
│   │   └── app_theme.dart
│   └── utils/
├── features/
│   ├── auth/
│   │   ├── data/
│   │   └── presentation/
│   │       ├── splash_screen.dart
│   │       └── login_screen.dart
│   ├── home/
│   │   └── presentation/
│   │       ├── home_screen.dart
│   │       └── main_screen.dart
│   ├── statistics/
│   │   └── presentation/
│   │       └── statistics_screen.dart
│   ├── notifications/
│   │   └── presentation/
│   │       └── notifications_screen.dart
│   └── profile/
│       └── presentation/
│           └── profile_screen.dart
├── models/
│   ├── student.dart
│   ├── subject.dart
│   ├── grade.dart
│   └── notification.dart
├── providers/
│   └── app_provider.dart
├── widgets/
│   ├── glassmorphic_card.dart
│   └── circular_progress_indicator_widget.dart
└── main.dart
```

## Getting Started

### Prerequisites

- Flutter SDK (3.10.8 or higher)
- Dart SDK
- Android Studio / VS Code
- Android Emulator / iOS Simulator / Physical Device

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd resultats
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## Usage

### Login Credentials
For testing purposes, you can use any email and password (minimum 6 characters).

### Navigation
The app features a bottom navigation bar with 4 main sections:
- **Home**: Dashboard with quick access to all features
- **Statistics**: View your academic performance charts
- **Notifications**: Stay updated with academic alerts
- **Profile**: Manage your profile and settings

## Features in Detail

### Animations
- Hero animations for smooth transitions
- Fade animations using animate_do
- Scale animations for interactive elements
- Slide transitions between screens
- Animated progress indicators
- All animations run at 60fps for smooth performance

### Data Persistence
- User authentication state
- Student profile information
- Settings preferences
- Stored locally using SharedPreferences

### Responsive Design
- Adapts to different screen sizes
- Optimized for mobile devices
- Material 3 design guidelines

## Development

### Adding New Features
1. Create model in `lib/models/`
2. Add business logic to provider in `lib/providers/`
3. Create UI screens in appropriate feature folder
4. Register routes in `main.dart`

### Testing
```bash
flutter test
```

### Building for Release

#### Android
```bash
flutter build apk --release
```

#### iOS
```bash
flutter build ios --release
```

## Dependencies

- `provider: ^6.1.2` - State management
- `shared_preferences: ^2.3.4` - Local storage
- `fl_chart: ^0.69.2` - Beautiful charts
- `animate_do: ^3.3.4` - Animation library
- `glassmorphism: ^3.0.0` - Glassmorphic effects

## Performance

- Optimized for 60fps animations
- Efficient state management
- Minimal rebuilds with Provider
- Lazy loading where applicable

## Future Enhancements

- SQLite database integration
- Push notifications
- Biometric authentication
- PDF export for grades
- Calendar integration
- Social features
- Multi-language support

## License

This project is licensed under the MIT License.

## Author

Created with ❤️ using Flutter

## Support

For issues and questions, please create an issue in the repository.
