import 'package:flutter/material.dart';

/// Centralized colors for the Nqti design system.
class AppPalette {
  const AppPalette._();

  // Light
  static const royalBlue = Color(0xFF2F6BFF);
  static const deepNavy = Color(0xFF081229);
  static const orange = Color(0xFFFF8A3D);
  static const softGray = Color(0xFFF3F5F9);
  static const white = Colors.white;

  // Dark
  static const darkBg = Color(0xFF060C1A);
  static const darkSurface = Color(0xFF0B1633);
  static const glowBlue = Color(0xFF2FA4FF);

  static Color mentionColor(double average) {
    if (average >= 16) return const Color(0xFF25D39A);
    if (average >= 14) return glowBlue;
    if (average >= 12) return orange;
    if (average >= 10) return const Color(0xFFFFC14A);
    return const Color(0xFFFF5A7A);
  }

  static LinearGradient backgroundGradient(Brightness b) {
    if (b == Brightness.dark) {
      return const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF050A16), Color(0xFF0A1736), Color(0xFF050A16)],
        stops: [0, 0.55, 1],
      );
    }
    return const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFFF7FAFF), Color(0xFFE9F0FF), Color(0xFFFFFFFF)],
      stops: [0, 0.55, 1],
    );
  }

  static LinearGradient glassGradient(Brightness b) {
    if (b == Brightness.dark) {
      return LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.white.withValues(alpha: 0.10),
          Colors.white.withValues(alpha: 0.04),
        ],
        stops: const [0, 1],
      );
    }
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Colors.white.withValues(alpha: 0.45),
        Colors.white.withValues(alpha: 0.12),
      ],
      stops: const [0, 1],
    );
  }

  static LinearGradient glassBorderGradient(Brightness b) {
    if (b == Brightness.dark) {
      return LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          glowBlue.withValues(alpha: 0.65),
          Colors.white.withValues(alpha: 0.08),
        ],
      );
    }
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        royalBlue.withValues(alpha: 0.55),
        Colors.white.withValues(alpha: 0.25),
      ],
    );
  }
}
