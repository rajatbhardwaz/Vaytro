import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

abstract class AppTheme {
  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.light(
      primary: AppColors.primaryRed,
      onPrimary: AppColors.lightCard,
      surface: AppColors.lightCard,
      onSurface: AppColors.lightPrimaryText,
    ),
    scaffoldBackgroundColor: AppColors.lightBackground,
    cardTheme: CardThemeData(
      color: Colors.black,
      elevation: 0,
      shadowColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: Colors.white.withOpacity(0.05)),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryRed,
        foregroundColor: AppColors.lightCard,
        textStyle: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        minimumSize: const Size(double.infinity, 56),
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.darkBackground,
      foregroundColor: AppColors.darkPrimaryText,
      elevation: 0,
      titleTextStyle: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColors.darkPrimaryText,
      ),
      iconTheme: const IconThemeData(color: AppColors.darkPrimaryText),
    ),
    textTheme: _buildTextTheme(ThemeData.light().textTheme),
  );

  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.dark(
      primary: AppColors.primaryRed,
      onPrimary: AppColors.darkPrimaryText,
      surface: AppColors.darkCard,
      onSurface: AppColors.darkPrimaryText,
    ),
    scaffoldBackgroundColor: AppColors.darkBackground,
    cardTheme: CardThemeData(
      color: Colors.black,
      elevation: 0,
      shadowColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: Colors.white.withOpacity(0.05)),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryRed,
        foregroundColor: AppColors.darkPrimaryText,
        textStyle: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        minimumSize: const Size(double.infinity, 56),
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.darkBackground,
      foregroundColor: AppColors.darkPrimaryText,
      elevation: 0,
      titleTextStyle: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColors.darkPrimaryText,
      ),
      iconTheme: const IconThemeData(color: AppColors.darkPrimaryText),
    ),
    textTheme: _buildTextTheme(ThemeData.dark().textTheme),
  );

  static TextTheme _buildTextTheme(TextTheme base) {
    return TextTheme(
      displayLarge: GoogleFonts.poppins(
        fontSize: base.displayLarge?.fontSize ?? 57,
        fontWeight: base.displayLarge?.fontWeight ?? FontWeight.w400,
        color: base.displayLarge?.color,
      ),
      displayMedium: GoogleFonts.poppins(
        fontSize: base.displayMedium?.fontSize ?? 45,
        fontWeight: base.displayMedium?.fontWeight ?? FontWeight.w400,
        color: base.displayMedium?.color,
      ),
      displaySmall: GoogleFonts.poppins(
        fontSize: base.displaySmall?.fontSize ?? 36,
        fontWeight: base.displaySmall?.fontWeight ?? FontWeight.w400,
        color: base.displaySmall?.color,
      ),
      headlineLarge: GoogleFonts.poppins(
        fontSize: base.headlineLarge?.fontSize ?? 32,
        fontWeight: base.headlineLarge?.fontWeight ?? FontWeight.w400,
        color: base.headlineLarge?.color,
      ),
      headlineMedium: GoogleFonts.poppins(
        fontSize: base.headlineMedium?.fontSize ?? 28,
        fontWeight: base.headlineMedium?.fontWeight ?? FontWeight.w400,
        color: base.headlineMedium?.color,
      ),
      headlineSmall: GoogleFonts.poppins(
        fontSize: base.headlineSmall?.fontSize ?? 24,
        fontWeight: base.headlineSmall?.fontWeight ?? FontWeight.w400,
        color: base.headlineSmall?.color,
      ),
      titleLarge: GoogleFonts.poppins(
        fontSize: base.titleLarge?.fontSize ?? 22,
        fontWeight: base.titleLarge?.fontWeight ?? FontWeight.w500,
        color: base.titleLarge?.color,
      ),
      titleMedium: GoogleFonts.poppins(
        fontSize: base.titleMedium?.fontSize ?? 16,
        fontWeight: base.titleMedium?.fontWeight ?? FontWeight.w500,
        color: base.titleMedium?.color,
      ),
      titleSmall: GoogleFonts.poppins(
        fontSize: base.titleSmall?.fontSize ?? 14,
        fontWeight: base.titleSmall?.fontWeight ?? FontWeight.w500,
        color: base.titleSmall?.color,
      ),
      bodyLarge: GoogleFonts.inter(
        fontSize: base.bodyLarge?.fontSize ?? 16,
        fontWeight: base.bodyLarge?.fontWeight ?? FontWeight.w400,
        color: base.bodyLarge?.color,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: base.bodyMedium?.fontSize ?? 14,
        fontWeight: base.bodyMedium?.fontWeight ?? FontWeight.w400,
        color: base.bodyMedium?.color,
      ),
      bodySmall: GoogleFonts.inter(
        fontSize: base.bodySmall?.fontSize ?? 12,
        fontWeight: base.bodySmall?.fontWeight ?? FontWeight.w400,
        color: base.bodySmall?.color,
      ),
      labelLarge: GoogleFonts.inter(
        fontSize: base.labelLarge?.fontSize ?? 14,
        fontWeight: base.labelLarge?.fontWeight ?? FontWeight.w500,
        color: base.labelLarge?.color,
      ),
      labelMedium: GoogleFonts.inter(
        fontSize: base.labelMedium?.fontSize ?? 12,
        fontWeight: base.labelMedium?.fontWeight ?? FontWeight.w500,
        color: base.labelMedium?.color,
      ),
      labelSmall: GoogleFonts.inter(
        fontSize: base.labelSmall?.fontSize ?? 11,
        fontWeight: base.labelSmall?.fontWeight ?? FontWeight.w500,
        color: base.labelSmall?.color,
      ),
    );
  }
}
