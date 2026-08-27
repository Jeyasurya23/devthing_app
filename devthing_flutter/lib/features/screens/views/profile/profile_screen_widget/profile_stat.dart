import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:flutter/material.dart';

Widget profileStat(String value, String label, BuildContext context) {
  return Column(
    children: [
      Text(value, style: AppTypography.heading2(context.colors.text1)),
      const SizedBox(height: 4),
      Text(label, style: AppTypography.body2(context.colors.text2)),
    ],
  );
}