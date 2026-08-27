import 'package:devthing/common/constants/colors.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/icon_badge.dart';
import 'package:flutter/material.dart';

class AccountdetailsRow extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;
  final String title;
  final String sub;
  final Color color;
  final VoidCallback submit;
  const AccountdetailsRow({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
    required this.title,
    required this.sub,
    required this.submit,
    this.color = AppColors.error,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconBadge(
          icon: icon,
          iconColor: iconColor,
          backgroundColor: backgroundColor,
          size: 48,
          iconSize: 24,
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTypography.body2(color)),
            Text(sub, style: AppTypography.body1(context.colors.text1)),
          ],
        ),
        const Spacer(),
        IconButton(
          onPressed: submit,
          icon: Icon(Icons.arrow_forward_ios),
          color: color,
        ),
      ],
    );
  }
}
