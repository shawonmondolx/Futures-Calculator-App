import 'package:flutter/material.dart';

class AppColors {
  static const Color lightGray = Color(0xFFD6D6D5); // For secondary text
  static const Color darkGray = Colors.white54; // For hints or disabled text
  static const Color brightGreen = Color(0xFF22FF1B); // For positive values
  static const Color brightBlue = Color(0xFF1D22FF); // For highlights or links
  static const Color brightRed = Color(
    0xFFFF1B1E,
  ); // For negative values or alerts
  static const Color backgroundColor = Color(0xFF252828); // Main background
  static const Color fieldColor = Color(0xFF1D2026); // Input fields or cards
  static const Color appBarColor = Color(0xFF1A1C20);

  // ✅ New text colors
  static const Color primaryText = Colors.white; // Main text
  static const Color secondaryText = lightGray; // Subtitle, hints
  static const Color accentText = brightBlue; // Highlighted text
  static const Color successText = brightGreen; // Positive/Profit text
  static const Color errorText = brightRed; // Negative/Loss text
}
