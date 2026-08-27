import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/icon_badge.dart';
import 'package:flutter/material.dart';

class NotificationPrefrenceRow extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;
  final String title;
  final String sub;
  final bool isSwitched;
  final ValueChanged<bool> switched;
  const NotificationPrefrenceRow({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
    required this.title,
    required this.sub,
    required this.isSwitched,
    required this.switched,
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
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTypography.body2(context.colors.text1)),
              Text(sub, style: AppTypography.body2(context.colors.text2)),
            ],
          ),
        ),
        const SizedBox(),
        Switch(
          value: isSwitched,
          inactiveThumbColor: context.colors.accent,
          trackOutlineColor: WidgetStateProperty.all(context.colors.accent),
          onChanged: switched,
        ),
      ],
    );
  }
}
