class ApiEndpoints {
  const ApiEndpoints._();

  static const String privacyPolicy = '/api/settings/privacy-policy';
  static const String terms = '/api/settings/terms';
  static const String questions = '/api/questions';
  static const String myQuestions = '/api/questions/me';
  static const String answers = '/api/answers';
  static const String answeredQuestions = '/api/questions/answered';
  static const String notificationBase = '/api/notifications';
  static const String getNotification = '/api/notifications/get-notification';
  static const String unreadCount = '/api/notifications/unread-count';
  static const String markAllNotification = '/api/notifications/mark-all-read';
}