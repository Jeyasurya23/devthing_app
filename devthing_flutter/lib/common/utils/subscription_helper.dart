class SubscriptionHelper {
  static int getDevAiLimit(String subscriptionType) {
    switch (subscriptionType.toUpperCase()) {
      case 'PREMIUM':
        return 50;

      case 'PRO':
        return 200;

      case 'FREE':
      default:
        return 3;
    }
  }
}