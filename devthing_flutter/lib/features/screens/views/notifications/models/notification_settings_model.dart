class NotificationSettingsModel {
  final bool allNotifications;
  final bool answerNotifications;
  final bool upvoteNotifications;
  final bool devAiNotifications;

  const NotificationSettingsModel({
    required this.allNotifications,
    required this.answerNotifications,
    required this.upvoteNotifications,
    required this.devAiNotifications,
  });

  NotificationSettingsModel copyWith({
    bool? allNotifications,
    bool? answerNotifications,
    bool? upvoteNotifications,
    bool? devAiNotifications,
  }) {
    return NotificationSettingsModel(
      allNotifications:
          allNotifications ?? this.allNotifications,
      answerNotifications:
          answerNotifications ?? this.answerNotifications,
      upvoteNotifications:
          upvoteNotifications ?? this.upvoteNotifications,
      devAiNotifications:
          devAiNotifications ?? this.devAiNotifications,
    );
  }
}