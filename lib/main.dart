import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'screens/home_screen.dart';
import 'widgets/app_palette.dart';

void main() {
  runApp(const NqtiApp());
}

/// Root of the application.
///
/// App structure:
/// - `models/` for domain models
/// - `services/` for pure calculation logic
/// - `screens/` and `widgets/` for presentation
class NqtiApp extends StatefulWidget {
  const NqtiApp({super.key});

  @override
  State<NqtiApp> createState() => _NqtiAppState();
}

class _NqtiAppState extends State<NqtiApp> {
  final ValueNotifier<ThemeMode> _themeMode = ValueNotifier(ThemeMode.dark);

  @override
  void dispose() {
    _themeMode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _themeMode,
      builder: (context, mode, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Nqti',
          themeMode: mode,
          theme: _lightTheme(),
          darkTheme: _darkTheme(),
          home: HomeScreen(themeMode: _themeMode),
        );
      },
    );
  }

  ThemeData _lightTheme() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppPalette.softGray,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppPalette.royalBlue,
        brightness: Brightness.light,
      ),
    );

    return base.copyWith(
      textTheme: GoogleFonts.plusJakartaSansTextTheme(base.textTheme).copyWith(
        displaySmall: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w900),
      ),
    );
  }

  ThemeData _darkTheme() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppPalette.darkBg,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppPalette.glowBlue,
        brightness: Brightness.dark,
      ),
    );

    return base.copyWith(
      textTheme: GoogleFonts.plusJakartaSansTextTheme(base.textTheme).copyWith(
        displaySmall: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w900),
      ),
    );
  }
}

