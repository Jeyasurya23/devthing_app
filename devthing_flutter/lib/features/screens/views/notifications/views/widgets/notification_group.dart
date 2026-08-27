import 'package:devthing/features/screens/views/notifications/models/notification_model.dart';

class NotificationGroup {
  final List<NotificationModel> items;
  final int? threadId;
  final String type;
  final String displayMessage;
  final DateTime createdAt;
  final bool isRead;
  final int count;

  const NotificationGroup({
    required this.items,
    required this.threadId,
    required this.type,
    required this.displayMessage,
    required this.createdAt,
    required this.isRead,
    required this.count,
  });

  List<int> get ids => items.map((n) => n.id).toList();

  bool get isCollapsible => count > 1;
}