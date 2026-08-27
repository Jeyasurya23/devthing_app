import 'package:devthing/features/auth/model/auth_model.dart';
import 'package:devthing/features/auth/model/user_model.dart';
import 'package:devthing/features/auth/repository/auth_repo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'auth.g.dart';

@Riverpod(keepAlive: true)
class CurrentAuth extends _$CurrentAuth {
  Future<void>? _activeUserFetch;

  @override
  Auth? build() {
    return null;
  }

  void setAuth(Auth auth) {
    state = auth;
  }

  void clearAuth() {
    state = null;
  }

  void updateUser(User user) {
    if (state == null) return;

    if (state!.user == user) return;

    state = Auth(
      token: state!.token,
      refreshToken: state!.refreshToken,
      user: user,
      expiresAt: state!.expiresAt,
      refreshExpiresAt: state!.refreshExpiresAt,
    );
  }

  Future<void> fetchUser() async {
    if (_activeUserFetch != null) return _activeUserFetch!;

    _activeUserFetch = _doFetchUser();
    try {
      await _activeUserFetch;
    } finally {
      _activeUserFetch = null;
    }
  }

  Future<void> _doFetchUser() async {
    final result = await ref.read(authRepoProvider).me();
    result.fold((_) {}, (user) => updateUser(user));
  }
}
