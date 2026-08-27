import 'package:devthing/common/model/failure.dart';
import 'package:devthing/common/network/endpoints.dart';
import 'package:devthing/common/network/network.dart';
import 'package:devthing/common/network/types.dart';
import 'package:devthing/common/service/flutter_secure_storage_service.dart';
import 'package:devthing/features/auth/model/auth_model.dart';
import 'package:devthing/features/auth/model/user_model.dart';
import 'package:devthing/common/network/auth_api_endpoints.dart';
import 'package:flutter/services.dart';
import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'oauth_repo.g.dart';

@Riverpod(keepAlive: true)
OAuthRepo oAuthRepo(Ref ref) => OAuthRepo(
  networkRepository: ref.watch(networkRepositoryProvider),
  storageService: ref.watch(flutterSecureStorageServiceProvider),
);

class OAuthRepo {
  final NetworkRepository _networkRepository;
  final FlutterSecureStorageService _storageService;

  OAuthRepo({required this._networkRepository, required this._storageService});

  FutureEither<Auth> loginWithGoogle() => _oauthLogin('google');
  FutureEither<Auth> loginWithGithub() => _oauthLogin('github');

  Future<Either<Failure, Auth>> _oauthLogin(String provider) async {
    try {
      // Open browser for OAuth
      final result = await FlutterWebAuth2.authenticate(
        url: '${Endpoints.baseUrl}/oauth2/authorization/$provider',
        callbackUrlScheme: 'devthing',
      );

      // Extract token from deep link
      final uri = Uri.parse(result);
      final token = uri.queryParameters['token'];

      if (token == null) {
        return Left(Failure(message: 'OAuth failed: no token received'));
      }

      // Save token to secure storage so network repo can attach it as Bearer header for /me call
      await _storageService.saveAuth(Auth(token: token,refreshToken: '', user: User.empty(), expiresAt: 0, refreshExpiresAt: 0));

      // Fetch full user profile from backend
      final meResult = await _networkRepository.getRequest(
        url: AuthEndpoints.me,
      );

      return meResult.fold(
        (failure) async {
          // Clean up token if /me fails
          await _storageService.clearAuth();
          return Left(failure);
        },
        (response) {
          try {
            final user = User.fromJson(response.data);
            // Return complete Auth with real user
            return Right(Auth(token: token,refreshToken: '', user: user, expiresAt: 0, refreshExpiresAt: 0));
          } catch (e) {
            return Left(Failure(message: 'Failed to parse user profile'));
          }
        },
      );
    } on PlatformException catch (e) {
      if (e.code == 'CANCELLED' || e.code == 'ERROR') {
        return Left(Failure(message: 'Login cancelled'));
      }
      return Left(Failure(message: 'OAuth login failed: ${e.message}'));
    }
  }
}
