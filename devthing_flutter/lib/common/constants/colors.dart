import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ── Dark Theme ────────────────────────────────────
  static const darkBg        = Color(0xFF09101A);
  static const darkSurface   = Color(0xFF141824);
  static const darkSurface2  = Color(0xFF1C2436);
  static const darkAccent    = Color(0xFF6EE7B7);
  static const darkAccentDim = Color(0x1F6EE7B7);
  static const darkText1     = Color(0xFFEDF0FF);
  static const darkText2     = Color(0xFF7A8BA0);
  static const darkText3     = Color(0xFF384255);
  static const darkBorder    = Color(0x12FFFFFF);

  // ── Light Theme ───────────────────────────────────
  static const lightBg       = Color(0xFFF0F3FF);
  static const lightSurface  = Color(0xFFFFFFFF);
  static const lightSurface2 = Color(0xFFE8ECFF);
  static const lightAccent   = Color(0xFF4F46E5);
  static const lightAccentDim= Color(0x1A4F46E5);
  static const lightText1    = Color(0xFF0F172A);
  static const lightText2    = Color(0xFF64748B);
  static const lightText3    = Color(0xFF94A3B8);
  static const lightBorder   = Color(0x14000000);

  // ── Tag Colors ────────────────────────────────────
  static const tagFlutter    = Color(0xFF1D9E75);
  static const tagFlutterBg  = Color(0x261D9E75);
  static const tagJava       = Color(0xFFD97706);
  static const tagJavaBg     = Color(0x26D97706);
  static const tagReact      = Color(0xFF0891B2);
  static const tagReactBg    = Color(0x260891B2);
  static const tagSpring     = Color(0xFF059669);
  static const tagSpringBg   = Color(0x26059669);
  static const tagCareer     = Color(0xFF7C3AED);
  static const tagCareerBg   = Color(0x267C3AED);

  // ── Semantic ──────────────────────────────────────
  static const error         = Color(0xFFEF4444);
  static const errorBg       = Color(0x26EF4444);
  static const success       = Color(0xFF10B981);
  static const warning       = Color(0xFFFF9800);
  static const Color warningBg = Color(0xFFFFF0CC);
  static const Color warningDark = Color(0xFFFBBF24);
  static const Color warningBgDark = Color(0xFF3B2F05);

  static const tagColors = [
    tagFlutter,
    tagJava,
    tagReact,
    tagSpring,
    tagCareer,
  ];

  static const tagBgColors = [
    tagFlutterBg,
    tagJavaBg,
    tagReactBg,
    tagSpringBg,
    tagCareerBg,
  ];
}