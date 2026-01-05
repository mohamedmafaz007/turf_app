import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF4ADE80);
  static const Color accent = Color(0xFFFACC15);
  static const Color danger = Color(0xFFEF4444);
  static const Color bgBlack = Color(0xFF050811);
  static const Color bgCard = Color(0xFF111827);
  static const Color textGray = Color(0xFF94A3B8);
  static const Color white = Colors.white;
  
  static const LinearGradient premiumGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF111827), Color(0xFF050811)],
  );

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, Color(0xFF22C55E)],
  );
}

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.bgBlack,
      primaryColor: AppColors.primary,
      fontFamily: 'Outfit', // Note: User needs to add this to pubspec
      textTheme: const TextTheme(
        headlineLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.primary),
        bodyMedium: TextStyle(fontSize: 14, color: AppColors.white),
        labelSmall: TextStyle(fontSize: 11, color: AppColors.textGray, fontWeight: FontWeight.bold),
      ),
      cardTheme: CardTheme(
        color: AppColors.bgCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
    );
  }
}
