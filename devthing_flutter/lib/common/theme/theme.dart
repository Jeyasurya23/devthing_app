import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.darkBg,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.darkAccent,
      surface: AppColors.darkSurface,
      onSurface: AppColors.darkText1,
      error: AppColors.error,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.darkBg,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      systemOverlayStyle: SystemUiOverlayStyle.light,
      iconTheme: IconThemeData(color: AppColors.darkText2),
      titleTextStyle: TextStyle(
        color: AppColors.darkText1, fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.darkSurface,
      selectedItemColor: AppColors.darkAccent,
      unselectedItemColor: AppColors.darkText3,
      elevation: 0,
    ),
    cardTheme: CardThemeData(
      color: AppColors.darkSurface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: AppColors.darkBorder, width: 0.5),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.darkSurface2,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.darkBorder, width: 0.5),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.darkBorder, width: 0.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.darkAccent, width: 1.5),
      ),
      hintStyle: const TextStyle(color: AppColors.darkText2, fontSize: 13),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    ),
    dividerTheme: const DividerThemeData(
      color: AppColors.darkBorder, thickness: 0.5,
    ),
    extensions: const [AppColorExtension.dark],
  );

  static ThemeData get light => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.lightBg,
    colorScheme: const ColorScheme.light(
      primary: AppColors.lightAccent,
      surface: AppColors.lightSurface,
      onSurface: AppColors.lightText1,
      error: AppColors.error,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.lightBg,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      systemOverlayStyle: SystemUiOverlayStyle.dark,
      iconTheme: IconThemeData(color: AppColors.lightText2),
      titleTextStyle: TextStyle(
        color: AppColors.lightText1, fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.lightSurface,
      selectedItemColor: AppColors.lightAccent,
      unselectedItemColor: AppColors.lightText3,
      elevation: 0,
    ),
    cardTheme: CardThemeData(
      color: AppColors.lightSurface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: AppColors.lightBorder, width: 0.5),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.lightSurface2,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.lightBorder, width: 0.5),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.lightBorder, width: 0.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.lightAccent, width: 1.5),
      ),
      hintStyle: const TextStyle(color: AppColors.lightText2, fontSize: 13),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    ),
    dividerTheme: const DividerThemeData(
      color: AppColors.lightBorder, thickness: 0.5,
    ),
    extensions: const [AppColorExtension.light],
  );
}

// Theme extension so any widget can do context.colors.accent
@immutable
class AppColorExtension extends ThemeExtension<AppColorExtension> {
  const AppColorExtension({
    required this.bg, required this.surface, required this.surface2,
    required this.accent, required this.accentDim,
    required this.text1, required this.text2, required this.text3,
    required this.border,
  });

  final Color bg, surface, surface2, accent, accentDim;
  final Color text1, text2, text3, border;

  static const dark = AppColorExtension(
    bg: AppColors.darkBg, surface: AppColors.darkSurface,
    surface2: AppColors.darkSurface2, accent: AppColors.darkAccent,
    accentDim: AppColors.darkAccentDim, text1: AppColors.darkText1,
    text2: AppColors.darkText2, text3: AppColors.darkText3,
    border: AppColors.darkBorder,
  );
  static const light = AppColorExtension(
    bg: AppColors.lightBg, surface: AppColors.lightSurface,
    surface2: AppColors.lightSurface2, accent: AppColors.lightAccent,
    accentDim: AppColors.lightAccentDim, text1: AppColors.lightText1,
    text2: AppColors.lightText2, text3: AppColors.lightText3,
    border: AppColors.lightBorder,
  );

  @override
  AppColorExtension copyWith({
    Color? bg, Color? surface, Color? surface2, Color? accent,
    Color? accentDim, Color? text1, Color? text2, Color? text3, Color? border,
  }) => AppColorExtension(
    bg: bg ?? this.bg, surface: surface ?? this.surface,
    surface2: surface2 ?? this.surface2, accent: accent ?? this.accent,
    accentDim: accentDim ?? this.accentDim, text1: text1 ?? this.text1,
    text2: text2 ?? this.text2, text3: text3 ?? this.text3,
    border: border ?? this.border,
  );

  @override
  AppColorExtension lerp(AppColorExtension? other, double t) {
    if (other is! AppColorExtension) return this;
    return AppColorExtension(
      bg: Color.lerp(bg, other.bg, t)!, surface: Color.lerp(surface, other.surface, t)!,
      surface2: Color.lerp(surface2, other.surface2, t)!, accent: Color.lerp(accent, other.accent, t)!,
      accentDim: Color.lerp(accentDim, other.accentDim, t)!, text1: Color.lerp(text1, other.text1, t)!,
      text2: Color.lerp(text2, other.text2, t)!, text3: Color.lerp(text3, other.text3, t)!,
      border: Color.lerp(border, other.border, t)!,
    );
  }
}

// Extension for easy access anywhere
extension ThemeContextX on BuildContext {
  AppColorExtension get colors => Theme.of(this).extension<AppColorExtension>()!;
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}