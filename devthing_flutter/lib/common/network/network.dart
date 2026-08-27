import 'package:devthing/common/provider/dio.dart';
import 'package:devthing/common/model/failure.dart';
import 'package:devthing/common/network/types.dart';
import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'network.g.dart';

@Riverpod(keepAlive: true)
NetworkRepository networkRepository(Ref ref) =>
    NetworkRepository(dio: ref.watch(dioProvider));

class NetworkRepository {
  final Dio _dio;

  NetworkRepository({required this._dio});

  String _extractMessage(DioException e) {
    final data = e.response?.data;

    if (data is Map<String, dynamic>) {
      return data["message"]?.toString() ?? e.message ?? "Something went wrong";
    }

    if (data is String && data.isNotEmpty) {
      return data;
    }

    return e.message ?? "Something went wrong";
  }

  FutureEither<Response> getRequest({required String url}) async {
    try {
      final result = await _dio.get(url);
      return Right(result);
    } on DioException catch (e) {
      return Left(
        Failure(
          message: _extractMessage(e),
        ),
      );
    } catch (e, st) {
      return Left(Failure(message: "Something went wrong", stackTrace: st));
    }
  }

  FutureEither<Response> postRequest({
    required String url,
    required Map<String, dynamic> body,
  }) async {
    try {
      final result = await _dio.post(url, data: body);
      return Right(result);
    } on DioException catch (e) {
      return Left(
        Failure(
          message: _extractMessage(e),
        ),
      );
    } catch (e, st) {
      return Left(Failure(message: "Something went wrong", stackTrace: st));
    }
  }

  FutureEither<Response> putRequest({
    required String url,
    required Map<String, dynamic> body,
  }) async {
    try {
      final result = await _dio.put(url, data: body);
      return Right(result);
    } on DioException catch (e) {
      return Left(
        Failure(
          message: _extractMessage(e),
        ),
      );
    } catch (e, st) {
      return Left(Failure(message: "Something went wrong", stackTrace: st));
    }
  }

  FutureEither<Response> deleteRequest({
    required String url,
    required Map<String, dynamic> body,
  }) async {
    try {
      final result = await _dio.delete(url, data: body);
      return Right(result);
    } on DioException catch (e) {
      return Left(
        Failure(
          message: _extractMessage(e),
        ),
      );
    } catch (e, st) {
      return Left(Failure(message: "Something went wrong", stackTrace: st));
    }
  }

  FutureEither<Response> patchRequest({
    required String url,
    required Map<String, dynamic> body,
  }) async {
    try {
      final result = await _dio.patch(url, data: body);

      return Right(result);
    } on DioException catch (e) {
      return Left(
        Failure(
          message: _extractMessage(e),
        ),
      );
    } catch (e, st) {
      return Left(Failure(message: "Something went wrong", stackTrace: st));
    }
  }
}
