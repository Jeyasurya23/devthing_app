import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/icon_badge.dart';
import 'package:flutter/material.dart';

class WhatHappensCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color bgColor;
  final String title;
  final String subTitle;

  const WhatHappensCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.bgColor,
    required this.title,
    required this.subTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconBadge(
          icon: icon,
          iconColor: iconColor,
          backgroundColor: bgColor,
          size: 48,
          iconSize: 24,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTypography.heading3(context.colors.text1)),
              Text(subTitle, style: AppTypography.body1(context.colors.text1)),
            ],
          ),
        ),
      ],
    );
  }
}