import 'package:flutter/material.dart';

class MediaQueryHelper {
  // Method to get adjusted font size based on screen width
  static double getFontSize(BuildContext context, double baseSize) {
    double screenWidth = MediaQuery.of(context).size.width;
    double fontSize = baseSize;

    // Adjust font size based on screen width
    if (screenWidth < 400) {
      fontSize = baseSize * 0.8; // Smaller screens (phones)
    } else if (screenWidth >= 400 && screenWidth < 800) {
      fontSize = baseSize; // Medium screens (tablets)
    } else {
      fontSize = baseSize * 1.2; // Larger screens (tablets, desktops)
    }

    return fontSize;
  }
}
