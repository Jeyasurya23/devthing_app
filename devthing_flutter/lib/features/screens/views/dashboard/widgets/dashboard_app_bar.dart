import 'package:devthing/common/constants/colors.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/widgets/notification_bell_button.dart';
import 'package:flutter/material.dart';

class DashboardAppBar extends StatelessWidget implements PreferredSizeWidget {
  const DashboardAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AppBar(
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleSpacing: 20,
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: isDark
                  ? AppColors.darkAccentDim
                  : AppColors.lightAccentDim,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isDark
                    ? AppColors.darkAccent.withValues(alpha: 0.3)
                    : AppColors.lightAccent.withValues(alpha: 0.3),
                width: 1,
              ),
            ),
            child: Icon(
              Icons.code_rounded,
              color: isDark ? AppColors.darkAccent : AppColors.lightAccent,
              size: 16,
            ),
          ),
          const SizedBox(width: 10),
          Text(
            'DevSpot',
            style: AppTypography.heading2(context.colors.text1),
          ),
        ],
      ),
      actions: [
        const NotificationBellButton()
      ],
    );
  }
}