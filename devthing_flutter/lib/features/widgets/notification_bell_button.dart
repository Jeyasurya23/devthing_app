import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/routes/app_route_constants.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/screens/views/notifications/controller/notification_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class NotificationBellButton extends ConsumerWidget {
  const NotificationBellButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unreadCount = ref.watch(unreadNotificationCountProvider);

    return Padding(
      padding: const EdgeInsets.only(right: 4),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          IconButton(
            onPressed: () =>
                context.pushNamed(AppRouteConstants.notificationRoute),
            icon: Icon(
              Icons.notifications_outlined,
              color: context.colors.text2,
              size: 24,
            ),
            tooltip: 'Notifications',
          ),
          if (unreadCount > 0)
            Positioned(
              top: 8,
              right: 6,
              child: AnimatedScale(
                scale: 1,
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOutBack,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    color: context.colors.accent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 16,
                    minHeight: 16,
                  ),
                  child: Text(
                    unreadCount > 99 ? '99+' : '$unreadCount',
                    style: AppTypography.body3(context.colors.bg)
                        .copyWith(fontWeight: FontWeight.w700, height: 1.2),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}