import 'package:devthing/common/service/flutter_secure_storage_service.dart';
import 'package:devthing/common/network/endpoints.dart';
import 'package:devthing/features/auth/model/auth_model.dart';
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dio.g.dart';

@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: Endpoints.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  final storageService = ref.read(flutterSecureStorageServiceProvider);
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {
        final auth = await storageService.getAuth();
        if (auth != null) {
          options.headers["Authorization"] = "Bearer ${auth.token}";
        }

        handler.next(options);
      },
      onError: (DioException error, handler) async {
        final statusCode = error.response?.statusCode;
        if (statusCode != 401) {
          return handler.next(error);
        }
        if (error.requestOptions.path.contains('/auth/refresh-token')) {
          await storageService.clearAuth();
          return handler.next(error);
        }

        try {
          final refreshToken = await storageService.getRefreshToken();

          if (refreshToken == null || refreshToken.isEmpty) {
            await storageService.clearAuth();
            return handler.next(error);
          }
          final refreshDio = Dio(
            BaseOptions(
              baseUrl: Endpoints.baseUrl,
              headers: {'Content-Type': 'application/json'},
            ),
          );

          final refreshResponse = await refreshDio.post(
            '/auth/refresh-token',
            data: {"refreshToken": refreshToken},
          );

          final newAuth = Auth.fromJson(
            refreshResponse.data as Map<String, dynamic>,
          );

          await storageService.saveAuth(newAuth);

          final retryOptions = error.requestOptions;
          retryOptions.headers["Authorization"] = "Bearer ${newAuth.token}";

          final retryResponse = await dio.fetch(retryOptions);
          return handler.resolve(retryResponse);

        } catch (e) {

          await storageService.clearAuth();
          return handler.next(error);
        }
      },
    ),
  );

  return dio;
}