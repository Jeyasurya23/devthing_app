import 'package:devthing/common/constants/colors.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;

extension StringX on String {
  String get timeAgo => timeago.format(DateTime.parse(this).toLocal());
  String get initials {
    final parts = trim().split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    return isNotEmpty ? this[0].toUpperCase() : '?';
  }

  bool get isValidEmail =>
      RegExp(r'^[\w\.-]+@[\w\.-]+\.\w{2,}$').hasMatch(this);

  Color get avatarBgColor {
    if (trim().isEmpty) return AppColors.tagFlutterBg;

    final letter = trim().toUpperCase()[0];

    if ('ABCDE'.contains(letter)) {
      return AppColors.tagFlutterBg;
    }

    if ('FGHIJ'.contains(letter)) {
      return AppColors.tagJavaBg;
    }

    if ('KLMNO'.contains(letter)) {
      return AppColors.tagReactBg;
    }

    if ('PQRST'.contains(letter)) {
      return AppColors.tagSpringBg;
    }

    return AppColors.tagCareerBg;
  }

  Color get avatarTextColor {
    if (trim().isEmpty) return AppColors.tagFlutter;

    final letter = trim().toUpperCase()[0];

    if ('ABCDE'.contains(letter)) {
      return AppColors.tagFlutter;
    }

    if ('FGHIJ'.contains(letter)) {
      return AppColors.tagJava;
    }

    if ('KLMNO'.contains(letter)) {
      return AppColors.tagReact;
    }

    if ('PQRST'.contains(letter)) {
      return AppColors.tagSpring;
    }

    return AppColors.tagCareer;
  }
}

extension ContextX on BuildContext {
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;
  EdgeInsets get padding => MediaQuery.of(this).padding;
}

Color colorFromHex(String hex) {
  return Color(int.parse(hex.replaceFirst('#', '0xFF')));
}

extension DateTimeX on DateTime {
  String get timeAgo => timeago.format(toLocal());
} 

extension SnackbarExtension on BuildContext {
  void showSnack(String msg, {bool isError = false}) {
    final isDark = Theme.of(this).brightness == Brightness.dark;

    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.only(left: 24, right: 24, bottom: 32),
          content: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              decoration: BoxDecoration(
                color: isError
                    ? const Color(0xFFE53935)
                    : (isDark ? AppColors.darkAccent : AppColors.lightAccent),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color:
                        (isError
                                ? const Color(0xFFE53935)
                                : (isDark
                                      ? AppColors.darkAccent
                                      : AppColors.lightAccent))
                            .withValues(alpha: 0.3),
                    blurRadius: 16,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: IntrinsicWidth(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isError
                          ? Icons.error_outline_rounded
                          : Icons.check_circle_outline_rounded,
                      color: isDark ? Colors.black : Colors.white,
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      child: Text(
                        msg,
                        style: AppTypography.body1(
                          isDark ? Colors.black : Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          duration: const Duration(seconds: 3),
        ),
      );
  }
}

extension NumberFormatX on int {
  String get compact {
    if (this >= 1000000) {
      return '${(this / 1000000).toStringAsFixed(
        this % 1000000 == 0 ? 0 : 1,
      )}M';
    }

    if (this >= 1000) {
      return '${(this / 1000).toStringAsFixed(
        this % 1000 == 0 ? 0 : 1,
      )}K';
    }

    return toString();
  }
}

extension DateFormatExtension on String {
  String toFormattedDate({
    bool showDay = false,
  }) {
    try {
      final date = DateTime.parse(this).toLocal();

      if (showDay) {
        return DateFormat('dd MMM yyyy').format(date);
      }

      return DateFormat('MMM yyyy').format(date);
    } catch (_) {
      return this;
    }
  }
}