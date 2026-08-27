import 'dart:convert';
import 'package:devthing/features/auth/model/auth_model.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'flutter_secure_storage_service.g.dart';

@Riverpod(keepAlive: true)
FlutterSecureStorageService flutterSecureStorageService(Ref ref) =>
    FlutterSecureStorageService();

class FlutterSecureStorageService {
  static const String _authKey = 'AUTH_KEY';

  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<void> saveAuth(Auth auth) async {
    await _storage.write(key: _authKey, value: jsonEncode(auth.toJson()));
  }

  Future<Auth?> getAuth() async {
    final authData = await _storage.read(key: _authKey);

    if (authData == null) {
      return null;
    }

    return Auth.fromJson(jsonDecode(authData) as Map<String, dynamic>);
  }

  Future<void> clearAuth() async {
    await _storage.delete(key: _authKey);
  }

  Future<void> clear() async {
    await _storage.deleteAll();
  }

  Future<String?> getRefreshToken() async {
    final auth = await getAuth();
    return auth?.refreshToken;
  }
}
