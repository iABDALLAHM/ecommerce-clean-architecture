import 'package:ecommerce_clean_architecture/constants.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_colors.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_styles.dart';
import 'package:flutter/material.dart';

abstract class AppTheme {
  static const Color seedColor = Color(0xFF1B5E37);
  static ThemeData lightTheme = ThemeData(
    fontFamily: kFontFamily,

    colorScheme: ColorScheme.fromSeed(
      brightness: Brightness.light,
      seedColor: seedColor,

      surface: Color(0xFFFFFFFF),
      surfaceContainer: Color(0xFFF9FAFA), // TextFieldsFillColor
      surfaceContainerLowest: Color(0xFFF3F5F7), // card Color
      surfaceContainerHigh: Color(0xFFF1F1F5), //
      onSurfaceVariant: Color(0xFFC9CECF), // onSurfaces
      onSurface: Color(0xFF0C0D0D),
      outlineVariant: Color(0xFFE6E9EA),
      outline: Color(0xFF4E5556),

      primary: Color(0xFF1B5E37),
      onPrimary: Color(0xFFFFFFFF),
      primaryContainer: Color(0xFFEEF8ED),
      onPrimaryContainer: Color(0xFF1B5E37),

      secondary: Color(0xFFFFB400),
      onSecondary: Color(0xFFFFFFFF),
      secondaryContainer: Color(0xFFF4A91F),
      onSecondaryContainer: Color(0xFFFFFFFF),

      error: Color(0xffF43F5E),
      onError: Color(0xFFFFFFFF),
      errorContainer: Color(0xFFFFF1F2),
      onErrorContainer: Color(0xFFE11D48),
    ),
    extensions: [AppColors.light],

    appBarTheme: AppBarTheme(
      
      centerTitle: true,
      elevation: 0,
      titleTextStyle: AppStyles.textStyle19Bold.copyWith(
        fontFamily: kFontFamily,
        color: Color(0xFF0C0D0D),
      ),
      backgroundColor: Color(0xFFFFFFFF),
    ),

    switchTheme: SwitchThemeData(
      padding: EdgeInsets.zero,
      thumbColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.selected)) {
          return Color(0xFFFFFFFF);
        }
        return Color(0xFFFFFFFF);
      }),

      trackOutlineColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.selected)) {
          return Colors.transparent;
        }
        return Colors.transparent;
      }),

      trackColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.selected)) {
          return Color(0xff1B5E37);
        }
        return AppColors.light.textHint;
      }),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.zero,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        backgroundColor: Color(0xff1B5E37),
        foregroundColor: Color(0xFFFFFFFF),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        elevation: 0,
        backgroundColor: Color(0xFFFFFFFF),
        foregroundColor: Color(0xFF0C0D0D),
        side: BorderSide(color: Color(0xFFDDDFDF)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      counterStyle: AppStyles.textStyle13Regular.copyWith(
        color: AppColors.light.textHint,
      ),
      filled: true,
      fillColor: Color(0xFFF9FAFA),
      suffixIconColor: Color(0xFFC9CECF),
      prefixIconColor: Color(0xFF0C0D0D),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide(color: Color(0xFFE6E9EA), width: 1),
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide(color: Color(0xFFE6E9EA), width: 1),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide(color: Color(0xFFE6E9EA), width: 1),
      ),

      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide(color: Color(0xffF43F5E), width: 1),
      ),

      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide(color: Color(0xFFE6E9EA), width: 1),
      ),

      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide(color: Color(0xffF43F5E), width: 1),
      ),

      errorStyle: TextStyle(fontSize: 0),
      hintStyle: AppStyles.textStyle13Bold.copyWith(
        color: AppColors.light.textHint,
      ),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    fontFamily: kFontFamily,
    textTheme: TextTheme(
      headlineMedium: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
      titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      titleSmall: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
      bodyLarge: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
      bodyMedium: TextStyle(fontSize: 11, fontWeight: FontWeight.w400),
      bodySmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
      labelLarge: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
      labelMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
      labelSmall: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
    ),
    colorScheme: ColorScheme.fromSeed(
      brightness: Brightness.dark,
      seedColor: seedColor,
      primary: Color(0xff059669),
      onPrimary: Color(0xffFFFFFF),
      primaryContainer: Color(0xff064E3B),
      onPrimaryContainer: Color(0xFF34D399),
      surface: Color(0xff0F172A),
      surfaceContainerLowest: Color(0xff1E293B),
      surfaceContainer: Color(0xFF0F172A).withValues(alpha: 0.80),
      onSurface: Color(0xffF8FAFC),
      onSurfaceVariant: Color(0xff94A3B8),
      outline: Color(0xff475569),
      outlineVariant: Color(0xff334155),
      error: Color(0xffF43F5E),
      onError: Color(0xFFFFFFFF),
      errorContainer: Color(0x1AF43F5E),
      onErrorContainer: Color(0xFFFB7185),
    ),
    extensions: [AppColors.dark],
  );
}
