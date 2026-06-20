import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'screens/home_screen.dart';
import 'widgets/app_palette.dart';

const _kThemeKey = 'theme_mode';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final savedMode = prefs.getString(_kThemeKey);
  final initialMode = savedMode == 'light' ? ThemeMode.light : ThemeMode.dark;
  runApp(NqtiApp(initialThemeMode: initialMode));
}

/// Root of the application.
///
/// App structure:
/// - `models/` for domain models
/// - `services/` for pure calculation logic
/// - `screens/` and `widgets/` for presentation
class NqtiApp extends StatefulWidget {
  final ThemeMode initialThemeMode;

  const NqtiApp({super.key, required this.initialThemeMode});

  @override
  State<NqtiApp> createState() => _NqtiAppState();
}

class _NqtiAppState extends State<NqtiApp> {
  late final ValueNotifier<ThemeMode> _themeMode;

  @override
  void initState() {
    super.initState();
    _themeMode = ValueNotifier(widget.initialThemeMode)
      ..addListener(_saveTheme);
  }

  Future<void> _saveTheme() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _kThemeKey,
      _themeMode.value == ThemeMode.light ? 'light' : 'dark',
    );
  }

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

