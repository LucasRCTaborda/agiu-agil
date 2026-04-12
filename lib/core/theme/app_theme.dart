import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/app_colors.dart';

class AppTheme {
  AppTheme._();

  // ──────────────────────────────────────────────
  // TEMA ESCURO (padrão para telas principais)
  // ──────────────────────────────────────────────
  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.darkBackground,
      colorScheme: const ColorScheme.dark(
        primary:        AppColors.primaryBlue,
        secondary:      AppColors.accentGreen,
        surface:        AppColors.darkSurface,
        background:     AppColors.darkBackground,
        onPrimary:      Colors.white,
        onSecondary:    Colors.white,
        onSurface:      AppColors.textPrimaryDark,
        onBackground:   AppColors.textPrimaryDark,
        error:          AppColors.priorityHigh,
      ),
      fontFamily: 'Inter',
      textTheme: _darkTextTheme,
      appBarTheme: const AppBarTheme(
        backgroundColor:  AppColors.darkBackground,
        elevation:        0,
        centerTitle:      false,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor:           Colors.transparent,
          statusBarBrightness:      Brightness.dark,
          statusBarIconBrightness:  Brightness.light,
        ),
        titleTextStyle: TextStyle(
          fontFamily:  'Inter',
          fontSize:    18,
          fontWeight:  FontWeight.w700,
          color:       AppColors.textPrimaryDark,
        ),
        iconTheme: IconThemeData(color: AppColors.textPrimaryDark),
      ),
      cardTheme: CardThemeData(
        color:        AppColors.darkCard,
        elevation:    0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled:           true,
        fillColor:        AppColors.darkCardElevated,
        contentPadding:   const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        border: OutlineInputBorder(
          borderRadius:  BorderRadius.circular(14),
          borderSide:    BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius:  BorderRadius.circular(14),
          borderSide:    const BorderSide(color: AppColors.darkBorder, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius:  BorderRadius.circular(14),
          borderSide:    const BorderSide(color: AppColors.primaryBlue, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius:  BorderRadius.circular(14),
          borderSide:    const BorderSide(color: AppColors.priorityHigh, width: 1.5),
        ),
        hintStyle: const TextStyle(
          color:      AppColors.textTertiaryDark,
          fontSize:   15,
          fontFamily: 'Inter',
        ),
        labelStyle: const TextStyle(
          color:      AppColors.textSecondaryDark,
          fontFamily: 'Inter',
        ),
        prefixIconColor: AppColors.textTertiaryDark,
        suffixIconColor: AppColors.textTertiaryDark,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor:  AppColors.primaryBlue,
          foregroundColor:  Colors.white,
          minimumSize:      const Size(double.infinity, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          elevation: 0,
          textStyle: const TextStyle(
            fontFamily:  'Inter',
            fontSize:    16,
            fontWeight:  FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primaryBlue,
          textStyle: const TextStyle(
            fontFamily:  'Inter',
            fontSize:    14,
            fontWeight:  FontWeight.w600,
          ),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.darkBorder,
        thickness: 1,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor:      AppColors.navBarDark,
        selectedItemColor:    AppColors.navActiveBlue,
        unselectedItemColor:  AppColors.navInactive,
        showSelectedLabels:   true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: TextStyle(
          fontFamily:  'Inter',
          fontSize:    11,
          fontWeight:  FontWeight.w600,
        ),
        unselectedLabelStyle: TextStyle(
          fontFamily:  'Inter',
          fontSize:    11,
          fontWeight:  FontWeight.w400,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.darkCard,
        contentTextStyle: const TextStyle(
          color: AppColors.textPrimaryDark,
          fontFamily: 'Inter',
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        behavior: SnackBarBehavior.floating,
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.primaryBlue,
        linearTrackColor: AppColors.darkBorder,
      ),
    );
  }

  // ──────────────────────────────────────────────
  // TEMA CLARO (formulários, onboarding)
  // ──────────────────────────────────────────────
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.lightBackground,
      colorScheme: const ColorScheme.light(
        primary:      AppColors.primaryBlue,
        secondary:    AppColors.accentGreen,
        surface:      AppColors.lightSurface,
        background:   AppColors.lightBackground,
        onPrimary:    Colors.white,
        onSecondary:  Colors.white,
        onSurface:    AppColors.textPrimaryLight,
        onBackground: AppColors.textPrimaryLight,
        error:        AppColors.priorityHigh,
      ),
      fontFamily: 'Inter',
      textTheme: _lightTextTheme,
      appBarTheme: const AppBarTheme(
        backgroundColor:  AppColors.lightBackground,
        elevation:        0,
        centerTitle:      false,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor:           Colors.transparent,
          statusBarBrightness:      Brightness.light,
          statusBarIconBrightness:  Brightness.dark,
        ),
        titleTextStyle: TextStyle(
          fontFamily:  'Inter',
          fontSize:    18,
          fontWeight:  FontWeight.w700,
          color:       AppColors.textPrimaryLight,
        ),
        iconTheme: IconThemeData(color: AppColors.textPrimaryLight),
      ),
      cardTheme: CardThemeData(
        color:    AppColors.lightCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled:         true,
        fillColor:      AppColors.lightCard,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide:   BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide:   const BorderSide(color: AppColors.lightBorder, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide:   const BorderSide(color: AppColors.primaryBlue, width: 2),
        ),
        hintStyle: const TextStyle(
          color:      AppColors.textTertiaryLight,
          fontSize:   15,
          fontFamily: 'Inter',
        ),
        prefixIconColor: AppColors.textTertiaryLight,
        suffixIconColor: AppColors.textTertiaryLight,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.buttonPrimary,
          foregroundColor: AppColors.buttonPrimaryText,
          minimumSize:     const Size(double.infinity, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          elevation: 0,
          textStyle: const TextStyle(
            fontFamily:    'Inter',
            fontSize:      16,
            fontWeight:    FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor:      AppColors.navBarLight,
        selectedItemColor:    AppColors.primaryBlue,
        unselectedItemColor:  AppColors.navInactive,
        showSelectedLabels:   true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }

  // ──────────────────────────────────────────────
  // TEXT THEMES
  // ──────────────────────────────────────────────
  static const TextTheme _darkTextTheme = TextTheme(
    displayLarge:  TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: AppColors.textPrimaryDark,   height: 1.2),
    displayMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.textPrimaryDark,   height: 1.2),
    displaySmall:  TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.textPrimaryDark,   height: 1.3),
    headlineLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.textPrimaryDark,   height: 1.3),
    headlineMedium:TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textPrimaryDark,   height: 1.3),
    headlineSmall: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimaryDark,   height: 1.4),
    titleLarge:    TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textPrimaryDark,   height: 1.4),
    titleMedium:   TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textPrimaryDark,   height: 1.4),
    titleSmall:    TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textSecondaryDark, height: 1.4),
    bodyLarge:     TextStyle(fontSize: 15, fontWeight: FontWeight.w400, color: AppColors.textPrimaryDark,   height: 1.5),
    bodyMedium:    TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.textSecondaryDark, height: 1.5),
    bodySmall:     TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.textTertiaryDark,  height: 1.5),
    labelLarge:    TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimaryDark,   letterSpacing: 0.3),
    labelMedium:   TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textSecondaryDark, letterSpacing: 0.5),
    labelSmall:    TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.textTertiaryDark,  letterSpacing: 0.5),
  );

  static const TextTheme _lightTextTheme = TextTheme(
    displayLarge:  TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: AppColors.textPrimaryLight,   height: 1.2),
    displayMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.textPrimaryLight,   height: 1.2),
    displaySmall:  TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.textPrimaryLight,   height: 1.3),
    headlineLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.textPrimaryLight,   height: 1.3),
    headlineMedium:TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textPrimaryLight,   height: 1.3),
    headlineSmall: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimaryLight,   height: 1.4),
    titleLarge:    TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textPrimaryLight,   height: 1.4),
    titleMedium:   TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textPrimaryLight,   height: 1.4),
    titleSmall:    TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textSecondaryLight, height: 1.4),
    bodyLarge:     TextStyle(fontSize: 15, fontWeight: FontWeight.w400, color: AppColors.textPrimaryLight,   height: 1.5),
    bodyMedium:    TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.textSecondaryLight, height: 1.5),
    bodySmall:     TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.textTertiaryLight,  height: 1.5),
    labelLarge:    TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimaryLight,   letterSpacing: 0.3),
    labelMedium:   TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textSecondaryLight, letterSpacing: 0.5),
    labelSmall:    TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.textTertiaryLight,  letterSpacing: 0.5),
  );
}
