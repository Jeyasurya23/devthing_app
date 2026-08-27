import 'package:devthing/common/utils/extensions.dart';

class NotificationModel {
  final int id;
  final String type;
  final String message;
  final DateTime createdAt;
  final bool isRead;
  final int? threadId;

  const NotificationModel({
    required this.id,
    required this.type,
    required this.message,
    required this.createdAt,
    required this.isRead,
    this.threadId,
  });

  String get time => createdAt.timeAgo;

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'],
      type: json['type'],
      message: json['message'],
      createdAt: DateTime.parse(json['createdAt']),
      isRead: (json['isRead'] ?? json['read']) as bool? ?? false,
      threadId: json['threadId'],
    );
  }
}
