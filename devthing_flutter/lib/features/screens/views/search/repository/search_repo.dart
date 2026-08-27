import 'package:devthing/common/model/failure.dart';
import 'package:devthing/common/network/api_endpoints.dart';
import 'package:devthing/common/network/network.dart';
import 'package:devthing/common/network/types.dart';
import 'package:devthing/features/screens/models/question_model.dart';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'search_repo.g.dart';

@Riverpod(keepAlive: true)
SearchRepository searchRepository(Ref ref) =>
    SearchRepository(networkRepository: ref.watch(networkRepositoryProvider));

class SearchRepository {
  final NetworkRepository _networkRepository;

  SearchRepository({required this._networkRepository});

  FutureEither<List<QuestionModel>> search(String query) async {
    final result = await _networkRepository.getRequest(
      url: '${ApiEndpoints.questions}/search?query=$query',
    );

    return result.fold(
      (failure) => Left(failure),
      (response) {
        try {
          final list = (response.data as List)
              .map((e) => QuestionModel.fromJson(e))
              .toList();
          return Right(list);
        } catch (_) {
          return Left(const Failure(message: "Failed to parse search results"));
        }
      },
    );
  }

  FutureEither<List<QuestionModel>> getTrendingQuestions() async {
    final result = await _networkRepository.getRequest(
      url: '${ApiEndpoints.questions}/trending',
    );

    return result.fold(
      (failure) => Left(failure),
      (response) {
        try {
          final list = (response.data as List)
              .map((e) => QuestionModel.fromJson(e))
              .toList();
          return Right(list);
        } catch (_) {
          return Left(const Failure(message: "Failed to parse trending"));
        }
      },
    );
  }

  FutureEither<Map<String, int>> getPopularTags() async {
    final result = await _networkRepository.getRequest(
      url: '${ApiEndpoints.questions}/popular-tags',
    );

    return result.fold(
      (failure) => Left(failure),
      (response) {
        try {
          final map = (response.data as Map<String, dynamic>)
              .map((k, v) => MapEntry(k, (v as num).toInt()));
          return Right(map);
        } catch (_) {
          return Left(const Failure(message: "Failed to parse popular tags"));
        }
      },
    );
  }
}