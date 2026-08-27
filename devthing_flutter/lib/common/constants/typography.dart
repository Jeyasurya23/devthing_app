
import 'package:devthing/common/constants/font.dart';
import 'package:flutter/material.dart';

class AppTypography {
  AppTypography._();

  static TextStyle heading1(Color color) => AppFonts.primary(
    fontSize: 28.0,
    fontWeight: FontWeight.w700,
    color: color,
    height: 1.2,
  );

  static TextStyle heading2(Color color) => AppFonts.primary(
    fontSize: 22.0,
    fontWeight: FontWeight.w700,
    color: color,
    height: 1.3,
  );

  static TextStyle heading3(Color color) => AppFonts.primary(
    fontSize: 18.0,
    fontWeight: FontWeight.w600,
    color: color,
    height: 1.4,
  );

  static TextStyle body1(Color color) => AppFonts.primary(
    fontSize: 15.0,
    color: color,
  );

  static TextStyle body2(Color color) => AppFonts.primary(
    fontSize: 13.0,
    color: color,
  );

  static TextStyle body3(Color color) => AppFonts.primary(
    fontSize: 11.0,
    color: color,
  );

  static TextStyle button(Color color) => AppFonts.primary(
    fontSize: 15.0,
    fontWeight: FontWeight.w600,
    color: color,
  );

  static TextStyle tag(Color color) => AppFonts.mono(
    fontSize: 10.0,
    color: color,
  );
}