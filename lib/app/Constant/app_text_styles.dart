import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';
import 'media_query.dart'; // Import the AppColors class

class AppTextStyles {
  static TextStyle heading1(BuildContext context) {
    return GoogleFonts.roboto(
      fontSize: MediaQueryHelper.getFontSize(
        context,
        24,
      ), // Adjust font size dynamically
      fontWeight: FontWeight.bold,
      color: AppColors.lightGray,
    );
  }

  static TextStyle heading2(BuildContext context) {
    return GoogleFonts.roboto(
      fontSize: MediaQueryHelper.getFontSize(
        context,
        14,
      ), // Adjust font size dynamically
      fontWeight: FontWeight.w600,
      color: AppColors.darkGray,
    );
  }

  static TextStyle bodyText(BuildContext context) {
    return GoogleFonts.roboto(
      fontSize: MediaQueryHelper.getFontSize(
        context,
        14,
      ), // Adjust font size dynamically
      fontWeight: FontWeight.normal,
      color: AppColors.darkGray,
    );
  }

  static TextStyle buttonText(BuildContext context) {
    return GoogleFonts.roboto(
      fontSize: MediaQueryHelper.getFontSize(
        context,
        16,
      ), // Adjust font size dynamically
      fontWeight: FontWeight.w600,
      color: AppColors.darkGray,
    );
  }
}
