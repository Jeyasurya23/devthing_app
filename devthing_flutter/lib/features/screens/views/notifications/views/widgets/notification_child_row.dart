import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/screens/views/notifications/models/notification_model.dart';
import 'package:devthing/features/screens/views/notifications/views/widgets/mark_as_read_button.dart';
import 'package:flutter/material.dart';

class NotificationChildRow extends StatelessWidget {
  final NotificationModel notification;
  final VoidCallback onTap;
  final VoidCallback onMarkAsRead;

  const NotificationChildRow({
    super.key,
    required this.notification,
    required this.onTap,
    required this.onMarkAsRead,
  });

  @override
  Widget build(BuildContext context) {
    final isRead = notification.isRead;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(56, 8, 16, 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isRead
                        ? context.colors.text3
                        : context.colors.accent,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notification.message,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.body2(
                        isRead ? context.colors.text2 : context.colors.text1,
                      ).copyWith(
                        fontWeight: isRead ? FontWeight.normal : FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      notification.time,
                      style: AppTypography.body3(context.colors.text2),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              if (!isRead)
                MarkAsReadButton(onTap: onMarkAsRead, compact: true)
              else
                const SizedBox(width: 44, height: 24),
            ],
          ),
        ),
      ),
    );
  }
}