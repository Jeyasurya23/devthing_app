import 'package:devthing/features/screens/views/notifications/models/notification_model.dart';
import 'package:devthing/features/screens/views/notifications/repository/notification_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notification_controller.g.dart';

@Riverpod(keepAlive: true)
class NotificationController extends _$NotificationController {
  @override
  FutureOr<List<NotificationModel>?> build() => null;

  Future<void> getNotifications({bool silent = false}) async {
    final hasCache = state.hasValue && state.value != null;
    if (!silent && !hasCache) {
      state = const AsyncLoading();
    }

    final result = await ref
        .read(notificationRepositoryProvider)
        .getNotifications();

    if (!ref.mounted) return;

    result.fold(
      (failure) {
        if ((!silent && !hasCache) || state.value == null) {
          state = AsyncError(failure, StackTrace.current);
        }
      },
      (data) => state = AsyncData(data),
    );
  }

  Future<void> markAllAsRead() async {
    final current = state.value;
    if (current == null) return;

    final previous = current;

    state = AsyncData(current
        .map((n) => NotificationModel(
              id: n.id,
              type: n.type,
              message: n.message,
              createdAt: n.createdAt,
              isRead: true,
              threadId: n.threadId,
            ))
        .toList());

    final result =
        await ref.read(notificationRepositoryProvider).markAllAsRead();

    if (!ref.mounted) return;

    result.fold(
      (failure) {
        state = AsyncData(previous);
        getNotifications(silent: true);
      },
      (_) {},
    );
  }

  Future<void> markAsRead(int notificationId) => markManyAsRead([notificationId]);

  Future<void> markManyAsRead(List<int> notificationIds) async {
    final current = state.value;
    if (current == null) return;

    final idsToMark = <int>{};
    for (final n in current) {
      if (notificationIds.contains(n.id) && !n.isRead) {
        idsToMark.add(n.id);
      }
    }

    if (idsToMark.isEmpty) return;

    final previous = current;

    state = AsyncData(current.map((n) {
      if (!idsToMark.contains(n.id)) return n;
      return NotificationModel(
        id: n.id,
        type: n.type,
        message: n.message,
        createdAt: n.createdAt,
        isRead: true,
        threadId: n.threadId,
      );
    }).toList());

    final repo = ref.read(notificationRepositoryProvider);
    final results = await Future.wait(idsToMark.map((id) => repo.markAsRead(id)));

    if (!ref.mounted) return;

    final anyFailed = results.any((r) => r.fold((_) => true, (_) => false));

    if (anyFailed) {
      state = AsyncData(previous);
      getNotifications(silent: true);
    }
  }

  int get unreadCount =>
      state.value?.where((n) => !n.isRead).length ?? 0;
}

@riverpod
int unreadNotificationCount(Ref ref) {
  final notifications = ref.watch(notificationControllerProvider).value;
  if (notifications == null) return 0;
  return notifications.where((n) => !n.isRead).length;
}