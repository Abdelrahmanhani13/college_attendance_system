import 'package:flutter/material.dart';

/// Curated color palette for the app — deep blue/purple dark theme.
class AppColors {
  AppColors._();

  // ── Primary Gradient ──
  static const Color primary = Color(0xFF7A5AF8); // Richer violet/blue
  static const Color primaryDark = Color(0xFF53389E);
  static const Color primaryLight = Color(0xFF9E77ED);

  // ── Accent ──
  static const Color accent = Color(0xFF2ED3B7); // Vibrant teal
  static const Color accentGreen = Color(0xFF12B76A);
  static const Color accentOrange = Color(0xFFF79009);
  static const Color accentRed = Color(0xFFF04438);

  // ── Background (Dark Theme) ──
  static const Color scaffoldBg = Color(0xFF0C111D); // Deep dark blue-grey
  static const Color cardBg = Color(0xFF161B26); // Slightly lighter for contrast
  static const Color cardBgLight = Color(0xFF1F242F); // Even lighter for inputs/hover
  static const Color surfaceBg = Color(0xFF1F242F);

  // ── Text ──
  static const Color textPrimary = Color(0xFFFCE7F6); // Soft white with a tiny tint
  static const Color textSecondary = Color(0xFF98A2B3); // Cool grey
  static const Color textHint = Color(0xFF667085);

  // ── Status ──
  static const Color success = Color(0xFF12B76A);
  static const Color warning = Color(0xFFF79009);
  static const Color error = Color(0xFFF04438);
  static const Color info = Color(0xFF2ED3B7);

  // ── Gradient ──
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF7A5AF8), Color(0xFF53389E), Color(0xFF2ED3B7)],
    stops: [0.0, 0.7, 1.0],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF161B26), Color(0xFF0F131D)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
