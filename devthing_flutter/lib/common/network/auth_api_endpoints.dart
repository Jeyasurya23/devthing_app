class AuthEndpoints {
  const AuthEndpoints._();

  static const login = '/auth/login';
  static const signup = '/auth/sign-up';
  static const verify = '/auth/verify';
  static const resend = '/auth/resend';
  static const me = '/auth/me';
  static const deactivate = '/auth/deactivate';
  static const reactivate = '/auth/reactivate';
  static const delete = '/auth/delete';
  static const updateProfile = '/auth/edit-profile';
  static const String changeEmail = "/auth/change-email";
  static const String changePassword = "/auth/change-password";
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword  = '/auth/reset-password';
  static const String refreshToken = '/auth/refresh-token';
  static String userById(int id) => '/auth/$id';
  static const String updatePinnedBadges = '/auth/me/pinned-badges';
  static const String registerDevice = '/api/devices';
  static const String unregisterDevice = '/api/devices';
}