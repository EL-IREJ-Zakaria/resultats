import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF00D4FF);
  static const Color secondary = Color(0xFF6C63FF);
  static const Color accent = Color(0xFFFFD600);
  static const Color background = Color(0xFF07142A);
  static const Color cardBackground = Color(0xFF0F2240);
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFFB0B8C8);
  
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient accentGradient = LinearGradient(
    colors: [accent, Color(0xFFFFB700)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF0F2240), Color(0xFF1A2F50)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
