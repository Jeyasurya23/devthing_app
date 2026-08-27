import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/routes/app_route_constants.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/screens/controllers/question_controller.dart';
import 'package:devthing/features/screens/views/notifications/controller/notification_controller.dart';
import 'package:devthing/features/screens/views/notifications/models/notification_model.dart';
import 'package:devthing/features/screens/views/notifications/views/widgets/notification_display_utils.dart';
import 'package:devthing/features/screens/views/notifications/views/widgets/notification_empty_state.dart';
import 'package:devthing/features/screens/views/notifications/views/widgets/notification_group.dart';
import 'package:devthing/features/screens/views/notifications/views/widgets/notification_section_header.dart';
import 'package:devthing/features/screens/views/notifications/views/widgets/notification_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class NotificationScreen extends ConsumerStatefulWidget {
  const NotificationScreen({super.key});

  @override
  ConsumerState<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends ConsumerState<NotificationScreen>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(notificationControllerProvider.notifier).getNotifications();
    });
  }

  void _markAllAsRead() {
    ref.read(notificationControllerProvider.notifier).markAllAsRead();
  }

  void _markGroupAsRead(NotificationGroup group) {
    ref
        .read(notificationControllerProvider.notifier)
        .markManyAsRead(group.ids);
  }

  void _markOneAsRead(int notificationId) {
    ref
        .read(notificationControllerProvider.notifier)
        .markAsRead(notificationId);
  }

  Future<void> _openThread(NotificationGroup group) async {
    final threadId = group.threadId;
    if (threadId == null) return;

    final controller = ref.read(getQuestionControllerProvider.notifier);
    await controller.getQuestion(threadId);

    if (!mounted) return;

    final questionState = ref.read(getQuestionControllerProvider);

    questionState.whenOrNull(
      data: (question) {
        if (question == null) return;
        context.pushNamed(AppRouteConstants.threadRoute, extra: question);
      },
    );
  }

  List<NotificationGroup> _collapseByThread(List<NotificationModel> items) {
    final byThread = <int, List<NotificationModel>>{};
    final singles = <NotificationModel>[];

    for (final n in items) {
      final threadId = n.threadId;
      if (threadId == null) {
        singles.add(n);
      } else {
        byThread.putIfAbsent(threadId, () => []).add(n);
      }
    }

    final groups = <NotificationGroup>[];

    byThread.forEach((threadId, list) {
      list.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      final latest = list.first;
      final allRead = list.every((n) => n.isRead);

      final message = list.length > 1
          ? '${list.length} ${allRead ? "" : "new "}updates on your question'
          : latest.message;

      groups.add(NotificationGroup(
        items: list,
        threadId: threadId,
        type: latest.type,
        displayMessage: message,
        createdAt: latest.createdAt,
        isRead: allRead,
        count: list.length,
      ));
    });

    for (final n in singles) {
      groups.add(NotificationGroup(
        items: [n],
        threadId: n.threadId,
        type: n.type,
        displayMessage: n.message,
        createdAt: n.createdAt,
        isRead: n.isRead,
        count: 1,
      ));
    }

    groups.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return groups;
  }

  List<MapEntry<String, List<NotificationGroup>>> _groupByDate(
    List<NotificationGroup> items,
  ) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final weekStart = today.subtract(const Duration(days: 7));
    final monthStart = DateTime(now.year, now.month, 1);

    final groups = <String, List<NotificationGroup>>{
      'Today': [],
      'Yesterday': [],
      'This Week': [],
      'This Month': [],
      'Older': [],
    };

    for (final n in items) {
      final d = DateTime(n.createdAt.year, n.createdAt.month, n.createdAt.day);

      if (d == today) {
        groups['Today']!.add(n);
      } else if (d == yesterday) {
        groups['Yesterday']!.add(n);
      } else if (d.isAfter(weekStart)) {
        groups['This Week']!.add(n);
      } else if (!d.isBefore(monthStart)) {
        groups['This Month']!.add(n);
      } else {
        groups['Older']!.add(n);
      }
    }

    groups.removeWhere((_, v) => v.isEmpty);
    return groups.entries.toList();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final notificationsState = ref.watch(notificationControllerProvider);

    final notifications =
        notificationsState.value ?? const <NotificationModel>[];

    final unreadCount = notifications.where((e) => !e.isRead).length;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          unreadCount > 0
              ? '${AppStrings.notification} ($unreadCount)'
              : AppStrings.notification,
          style: AppTypography.heading2(context.colors.text1),
        ),
        centerTitle: false,
        actions: [
          if (unreadCount > 0)
            TextButton(
              onPressed: _markAllAsRead,
              child: const Text(AppStrings.markAsRead),
            ),
        ],
      ),
      body: SafeArea(
        child: notificationsState.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline_rounded,
                      size: 56,
                      color: context.colors.text2,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Couldn't load notifications",
                      style: AppTypography.heading3(context.colors.text1),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Check your connection and try again.",
                      style: AppTypography.body2(context.colors.text2),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    TextButton(
                      onPressed: () => ref
                          .read(notificationControllerProvider.notifier)
                          .getNotifications(),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          },
          data: (notifications) {
            final items = notifications ?? [];

            if (items.isEmpty) {
              return const NotificationEmptyState();
            }

            final collapsed = _collapseByThread(items);
            final grouped = _groupByDate(collapsed);

            return RefreshIndicator(
              onRefresh: () => ref
                  .read(notificationControllerProvider.notifier)
                  .getNotifications(silent: true),
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: grouped.length,
                itemBuilder: (context, sectionIndex) {
                  final section = grouped[sectionIndex];

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      NotificationSectionHeader(title: section.key),
                      ...List.generate(section.value.length, (i) {
                        final group = section.value[i];
                        return Column(
                          children: [
                            NotificationTile(
                              key: ValueKey(group.ids.join('-')),
                              group: group,
                              icon: iconForNotificationType(group.type),
                              onTap: () => _openThread(group),
                              onMarkGroupAsRead: () => _markGroupAsRead(group),
                              onMarkOneAsRead: _markOneAsRead,
                            ),
                            if (i != section.value.length - 1)
                              Divider(
                                height: 1,
                                indent: 72,
                                color: context.colors.text3.withValues(alpha: 0.4),
                              ),
                          ],
                        );
                      }),
                      const SizedBox(height: 4),
                    ],
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}