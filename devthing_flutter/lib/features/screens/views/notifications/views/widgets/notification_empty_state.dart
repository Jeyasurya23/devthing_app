import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:flutter/material.dart';

class NotificationEmptyState extends StatelessWidget {
  const NotificationEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.notifications_none_rounded,
              size: 72,
              color: context.colors.text2,
            ),
            const SizedBox(height: 16),
            Text(
              AppStrings.noNotificationYet,
              textAlign: TextAlign.center,
              style: AppTypography.heading3(context.colors.text1),
            ),
            const SizedBox(height: 8),
            Text(
              AppStrings.noNotificationYetDesc,
              textAlign: TextAlign.center,
              style: AppTypography.body2(context.colors.text2),
            ),
          ],
        ),
      ),
    );
  }
}