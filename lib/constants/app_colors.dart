import 'package:flutter/material.dart';

class AppColors {
  // ===== SCREEN COLORS (Zahra App Style) =====

  // Main Dark Background - Deep Teal/Emerald
  static const primary = Color(0xFF1B4D53);       // Deep Teal (Main screen bg)
  static const primaryDark = Color(0xFF1B4D53);   // Same as primary
  static const primaryLight = Color(0xFF2A6B73);  // Lighter Teal for hover

  // Gold Accents - Muted Gold (Icons, Borders, Highlights)
  static const gold = Color(0xFFC5A358);          // Muted Islamic Gold
  static const goldLight = Color(0xFFD9BF7A);     // Light Gold
  static const goldDark = Color(0xFFA88840);      // Dark Gold

  // Text & Outlines - Soft White/Light Grey
  static const textLight = Color(0xFFE0E0E0);     // Soft White text
  static const textDark = Color(0xFFF5F5F5);      // Almost White for contrast
  static const outline = Color(0xFFE0E0E0);       // Button outlines

  // Cards & Surfaces
  static const cardBg = Color(0xFF2A6068);        // Slightly lighter teal for cards
  static const surfaceLight = Color(0xFF357D87);  // Lighter surface

  // Background Gradient Colors (Poster Style)
  static const gradientTop = Color(0xFFA8D5BA);   // Soft Light Green
  static const gradientBottom = Color(0xFF7FB899); // Subdued Green
  static const gradientCenter = Color(0xFF8FC4A8); // Mid Green

  // Borders
  static const border = Color(0xFFC5A358);        // Gold border (matching accent)

  // Compatibility with existing code
  static const cream = primary;                    // For backward compatibility
  static const background = primary;               // Main bg is dark teal
}