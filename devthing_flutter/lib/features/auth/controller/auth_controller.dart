import 'package:devthing/common/provider/auth.dart';
import 'package:devthing/common/service/flutter_secure_storage_service.dart';
import 'package:devthing/common/service/push_notification_service.dart';
import 'package:devthing/common/service/shared_preferences_service.dart';
import 'package:devthing/common/routes/router.dart';
import 'package:devthing/features/auth/model/auth_model.dart';
import 'package:devthing/features/auth/model/signup_response_model.dart';
import 'package:devthing/features/auth/model/user_model.dart';
import 'package:devthing/features/auth/repository/auth_repo.dart';
import 'package:devthing/features/auth/repository/oauth_repo.dart';
import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'auth_controller.g.dart';

@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  @override
  bool build() {
    return false;
  }

  Future<void> signup({
    required String fullName,
    required String username,
    required String email,
    required String password,
    required String description,
    required List<String> techStacks,
    required void Function(SignupResponseModel) onSuccess,
    required void Function(String) onFailure,
  }) async {
    state = true;

    final result = await ref
        .read(authRepoProvider)
        .signup(
          fullName: fullName,
          username: username,
          email: email,
          password: password,
          description: description,
          techStacks: techStacks,
        );

    state = false;

    result.fold(
      (failure) => onFailure(failure.message),
      (response) => onSuccess(response),
    );
  }

  Future<void> login({
    required String email,
    required String password,
    required void Function(Auth) onSuccess,
    required void Function(String) onFailure,
  }) async {
    state = true;

    final authRepo = ref.read(authRepoProvider);

    final result = await authRepo.login(email: email, password: password);

    state = false;

    await result.fold(
      (failure) async {
        onFailure(failure.message);
      },
      (auth) async {
        // Save token
        await ref.read(flutterSecureStorageServiceProvider).saveAuth(auth);

        await ref.read(flutterSecureStorageServiceProvider).getAuth();

        // Update auth provider
        ref.read(currentAuthProvider.notifier).setAuth(auth);

        await _registerPushToken();

        await me();

        onSuccess(auth);
      },
    );
  }

  Future<void> _registerPushToken() async {
    final token = await PushNotificationService.requestPermissionAndGetToken();
    if (token == null) return;

    await ref
        .read(authRepoProvider)
        .registerDevice(
          token: token,
          platform: PushNotificationService.platform,
        );

    PushNotificationService.onTokenRefresh.listen((newToken) {
      ref
          .read(authRepoProvider)
          .registerDevice(
            token: newToken,
            platform: PushNotificationService.platform,
          );
    });
  }

  Future<void> loginWithGoogle({
    required void Function(Auth) onSuccess,
    required void Function(String) onFailure,
  }) async {
    state = true;

    final result = await ref.read(oAuthRepoProvider).loginWithGoogle();

    state = false;

    await result.fold((failure) async => onFailure(failure.message), (
      auth,
    ) async {
      // Overwrite the temporary auth with the complete one
      await ref.read(flutterSecureStorageServiceProvider).saveAuth(auth);
      ref.read(currentAuthProvider.notifier).setAuth(auth);
      onSuccess(auth);
    });
  }

  Future<void> loginWithGithub({
    required void Function(Auth) onSuccess,
    required void Function(String) onFailure,
  }) async {
    state = true;

    final result = await ref.read(oAuthRepoProvider).loginWithGithub();

    state = false;

    await result.fold((failure) async => onFailure(failure.message), (
      auth,
    ) async {
      await ref.read(flutterSecureStorageServiceProvider).saveAuth(auth);
      ref.read(currentAuthProvider.notifier).setAuth(auth);
      onSuccess(auth);
    });
  }

  Future<void> me() async {
    final result = await ref.read(authRepoProvider).me();

    await result.fold(
      (failure) async {
        if (failure.message.contains("403") ||
            failure.message.contains("401") ||
            failure.message.contains("Session expired") ||
            failure.message.contains("Token expired")) {

          await logout();
        }
      },
      (user) {
        ref.read(currentAuthProvider.notifier).updateUser(user);
      },
    );
  }

  Future<void> updateProfile(
    User user, {
    required VoidCallback onSuccess,
    required void Function(String) onFailure,
  }) async {
    state = true;

    final result = await ref.read(authRepoProvider).updateProfile(user);

    state = false;

    result.fold((failure) => onFailure(failure.message), (updatedUser) {
      ref.read(currentAuthProvider.notifier).updateUser(updatedUser);

      onSuccess();
    });
  }

  Future<void> verifyEmail({
    required String email,
    required String otp,
    required VoidCallback onSuccess,
    required void Function(String) onFailure,
  }) async {
    state = true;

    final result = await ref
        .read(authRepoProvider)
        .verifyEmail(email: email, otp: otp);

    state = false;

    result.fold((failure) => onFailure(failure.message), (_) => onSuccess());
  }

  Future<void> resendVerificationEmail({
    required String email,
    required VoidCallback onSuccess,
    required void Function(String) onFailure,
  }) async {
    state = true;

    final result = await ref
        .read(authRepoProvider)
        .resendVerificationEmail(email);

    state = false;

    result.fold((failure) => onFailure(failure.message), (_) => onSuccess());
  }

  Future<void> changeEmail({
    required String newEmail,
    required String password,
    required VoidCallback onSuccess,
    required void Function(String) onFailure,
  }) async {
    state = true;

    final result = await ref
        .read(authRepoProvider)
        .changeEmail(newEmail: newEmail, password: password);

    state = false;

    await result.fold((failure) async => onFailure(failure.message), (_) async {
      await me();
      onSuccess();
    });
  }

  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
    required VoidCallback onSuccess,
    required void Function(String) onFailure,
  }) async {
    state = true;

    final result = await ref
        .read(authRepoProvider)
        .changePassword(oldPassword: oldPassword, newPassword: newPassword);

    state = false;

    result.fold((failure) => onFailure(failure.message), (_) => onSuccess());
  }

  Future<void> reactivateAccount({
    required String email,
    required String password,
    required VoidCallback onSuccess,
    required void Function(String) onFailure,
  }) async {
    state = true;

    final result = await ref
        .read(authRepoProvider)
        .reactivateAccount(email: email, password: password);

    state = false;

    result.fold((failure) => onFailure(failure.message), (_) => onSuccess());
  }

  Future<void> forgotPassword({
    required String email,
    required VoidCallback onSuccess,
    required void Function(String) onFailure,
  }) async {
    state = true;

    final result = await ref
        .read(authRepoProvider)
        .forgotPassword(email: email);

    state = false;

    result.fold((failure) => onFailure(failure.message), (_) => onSuccess());
  }

  Future<void> resetPassword({
    required String email,
    required String otp,
    required String newPassword,
    required VoidCallback onSuccess,
    required void Function(String) onFailure,
  }) async {
    state = true;

    final result = await ref
        .read(authRepoProvider)
        .resetPassword(email: email, otp: otp, newPassword: newPassword);

    state = false;

    result.fold((failure) => onFailure(failure.message), (_) => onSuccess());
  }

  Future<void> deactivateAccount({
    required String password,
    required VoidCallback onSuccess,
    required void Function(String) onFailure,
  }) async {
    state = true;

    final result = await ref.read(authRepoProvider).deactivateAccount(password);

    state = false;

    await result.fold((failure) async => onFailure(failure.message), (_) async {
      await logout();
      onSuccess();
    });
  }

  Future<void> deleteAccount({
    required String password,
    required VoidCallback onSuccess,
    required void Function(String) onFailure,
  }) async {
    state = true;

    final result = await ref.read(authRepoProvider).deleteAccount(password);

    state = false;

    await result.fold((failure) async => onFailure(failure.message), (_) async {
      await logout();
      onSuccess();
    });
  }

  Future<void> logout() async {
    final currentToken = await PushNotificationService.getCurrentToken();
    if (currentToken != null) {
      await ref.read(authRepoProvider).unregisterDevice(currentToken);
    }

    await ref.read(flutterSecureStorageServiceProvider).getAuth();

    await ref.read(flutterSecureStorageServiceProvider).clearAuth();

    await ref.read(flutterSecureStorageServiceProvider).getAuth();

    ref.read(currentAuthProvider.notifier).clearAuth();

    await SharedPreferencesService.clearUserData();

    // ✅ Invalidate so a fresh GoRouter is created on next login
    ref.invalidate(routerProvider);
  }
}
