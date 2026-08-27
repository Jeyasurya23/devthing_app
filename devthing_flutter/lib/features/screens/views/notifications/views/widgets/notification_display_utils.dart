import 'package:flutter/material.dart';

IconData iconForNotificationType(String type) {
  switch (type) {
    case 'answer':
      return Icons.question_answer_outlined;
    case 'reply':
      return Icons.reply_outlined;
    case 'ai':
      return Icons.auto_awesome;
    case 'upvote':
      return Icons.arrow_upward_rounded;
    default:
      return Icons.notifications_none_rounded;
  }
}

String timeAgo(DateTime dt) {
  final diff = DateTime.now().difference(dt);
  if (diff.inMinutes < 1) return 'just now';
  if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
  if (diff.inHours < 24) return '${diff.inHours}h ago';
  if (diff.inDays < 7) return '${diff.inDays}d ago';
  return '${dt.day}/${dt.month}/${dt.year}';
}