import 'package:devthing/features/auth/model/user_model.dart';

class Auth {
  final User user;
  final String token;
  final String refreshToken;
  final int expiresAt;
  final int refreshExpiresAt;

  Auth({
    required this.user,
    required this.token,
    required this.refreshToken,
    required this.expiresAt,
    required this.refreshExpiresAt,
  });

  factory Auth.fromJson(Map<String, dynamic> json) {
    return Auth(
      user: User.fromJson(json['user']),
      token: json['token'],
      refreshToken: json['refreshToken'] ?? '',
      expiresAt: json['expiresAt'] ?? 0,
      refreshExpiresAt: json['refreshExpiresAt'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user': user.toJson(),
      'token': token,
      'refreshToken': refreshToken,
      'expiresAt': expiresAt,
      'refreshExpiresAt': refreshExpiresAt,
    };
  }
}