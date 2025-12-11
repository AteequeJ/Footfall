import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color primaryBlue = Color(0xFF0057FF);
  static const Color darkBackground = Color(0xFF000000);
  static const Color cardBackground = Colors.white;
  static const Color textDark = Color(0xFF1A1A1A);
  static const Color textLight = Color(0xFF888888);
  static const Color surfaceGrey = Color(0xFFF5F6FA);
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: AppColors.primaryBlue,
      scaffoldBackgroundColor: AppColors.surfaceGrey,
      textTheme: GoogleFonts.poppinsTextTheme(),
    );
  }
}
