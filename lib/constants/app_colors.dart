import 'package:flutter/material.dart';

class AppColors {
  // ===== BLACK + GOLD THEME =====

  // Gold - Primary
  static const gold = Color(0xFFD4AF37);           // Premium Gold
  static const goldLight = Color(0xFFF3E5AB);       // Light Gold
  static const goldDark = Color(0xFFB8960C);        // Dark Gold

  // Background - Black
  static const background = Color(0xFF121212);      // Pure Black Background
  static const cardBg = Color(0xFF1E1E1E);          // Dark Grey Cards
  static const surface = Color(0xFF2D2D2D);         // Slightly lighter surface

  // Text Colors - White/Grey
  static const textDark = Color(0xFFFFFFFF);        // Pure White (Main text)
  static const textLight = Color(0xFFE0E0E0);       // Off-White (Subtitle)
  static const textHint = Color(0xFFA0A0A0);        // Light Grey (Hint text)

  // Accent - Gold
  static const accent = Color(0xFFD4AF37);          // Gold Accent

  // Borders
  static const border = Color(0xFF333333);          // Dark Border

  // Icons
  static const iconLight = Color(0xFFFFFFFF);       // White Icons
  static const iconDark = Color(0xFFA0A0A0);        // Grey Icons

  // For backward compatibility
  static const cream = background;
  static const primary = gold;
  static const primaryDark = goldDark;
  static const primaryLight = goldLight;
  static const green = gold;
  static const mint = gold;
}