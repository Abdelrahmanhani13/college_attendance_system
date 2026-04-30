import 'package:flutter/material.dart';

/// Ultra-premium color palette for the "College Attendance System".
/// Uses a "Nebula Dark" theme with deep purples, vibrant teals, and glassmorphism tokens.
class AppColors {
  AppColors._();

  // ── Core Brand Colors ──
  static const Color primary = Color(0xFF6366F1); // Indigo-600
  static const Color primaryLight = Color(0xFF818CF8); // Indigo-400
  static const Color primaryDark = Color(0xFF4338CA); // Indigo-700
  
  static const Color accent = Color(0xFF10B981); // Emerald-500
  static const Color accentSecondary = Color(0xFFF43F5E); // Rose-500

  // ── Surface & Background (Nebula Dark) ──
  static const Color scaffoldBg = Color(0xFF030712); // Gray-950 (Extremely deep)
  static const Color cardBg = Color(0xFF111827); // Gray-900
  static const Color cardBgLight = Color(0xFF1F2937); // Gray-800
  static const Color glassBg = Color(0x1AFFFFFF); // Ultra-thin glass
  static const Color glassBorder = Color(0x33FFFFFF); // Glass border
  
  // ── Text Palette ──
  static const Color textPrimary = Color(0xFFF9FAFB); // Gray-50
  static const Color textSecondary = Color(0xFF9CA3AF); // Gray-400
  static const Color textTertiary = Color(0xFF6B7280); // Gray-500
  static const Color textHint = Color(0xFF4B5563); // Gray-600

  // ── Status Colors ──
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // ── Premium Gradients ──
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)], // Indigo to Violet
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFF10B981), Color(0xFF3B82F6)], // Emerald to Blue
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient surfaceGradient = LinearGradient(
    colors: [Color(0xFF111827), Color(0xFF030712)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
  
  static const LinearGradient glassGradient = LinearGradient(
    colors: [
      Color(0x33FFFFFF),
      Color(0x0DFFFFFF),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ── Backward Compatibility ──
  static LinearGradient get cardGradient => surfaceGradient;
  static Color get accentGreen => success;
  static Color get accentOrange => warning;
  static Color get accentRed => error;
  static Color get surfaceBg => cardBg;
}
