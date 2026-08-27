import 'package:devthing/features/screens/views/search/repository/search_repo.dart';
import 'package:devthing/features/screens/models/question_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'search_controller.g.dart';

@Riverpod(keepAlive: true)
class SearchController extends _$SearchController {
  String? _lastQuery;

  String? get lastQuery => _lastQuery;

  @override
  FutureOr<List<QuestionModel>?> build() => null;

  Future<void> search(String query) async {
    _lastQuery = query.trim();

    if (query.trim().isEmpty) {
      state = const AsyncData(null);
      return;
    }

    state = const AsyncLoading();

    final result = await ref
        .read(searchRepositoryProvider)
        .search(query);

    if (!ref.mounted) return;
    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      (data) => AsyncData(data),
    );
  }
}

@Riverpod(keepAlive: true)
class TrendingQuestionsController extends _$TrendingQuestionsController {
  @override
  FutureOr<List<QuestionModel>?> build() => null;

  Future<void> getTrending() async {
    state = const AsyncLoading();

    final result = await ref
        .read(searchRepositoryProvider)
        .getTrendingQuestions();

    if (!ref.mounted) return;
    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      (data) => AsyncData(data),
    );
  }
}

@Riverpod(keepAlive: true)
class PopularTagsController extends _$PopularTagsController {
  @override
  FutureOr<Map<String, int>?> build() => null;

  Future<void> getPopularTags() async {
    state = const AsyncLoading();

    final result = await ref
        .read(searchRepositoryProvider)
        .getPopularTags();

    if (!ref.mounted) return;
    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      (data) => AsyncData(data),
    );
  }
}