// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SearchController)
final searchControllerProvider = SearchControllerProvider._();

final class SearchControllerProvider
    extends $AsyncNotifierProvider<SearchController, List<QuestionModel>?> {
  SearchControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'searchControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$searchControllerHash();

  @$internal
  @override
  SearchController create() => SearchController();
}

String _$searchControllerHash() => r'f004271cb5c1bffdd4a47357923c536650f0dc4a';

abstract class _$SearchController extends $AsyncNotifier<List<QuestionModel>?> {
  FutureOr<List<QuestionModel>?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<QuestionModel>?>, List<QuestionModel>?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<QuestionModel>?>,
                List<QuestionModel>?
              >,
              AsyncValue<List<QuestionModel>?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(TrendingQuestionsController)
final trendingQuestionsControllerProvider =
    TrendingQuestionsControllerProvider._();

final class TrendingQuestionsControllerProvider
    extends
        $AsyncNotifierProvider<
          TrendingQuestionsController,
          List<QuestionModel>?
        > {
  TrendingQuestionsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'trendingQuestionsControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$trendingQuestionsControllerHash();

  @$internal
  @override
  TrendingQuestionsController create() => TrendingQuestionsController();
}

String _$trendingQuestionsControllerHash() =>
    r'c31162fbde5435285b8feeb6b5a29728be4f632a';

abstract class _$TrendingQuestionsController
    extends $AsyncNotifier<List<QuestionModel>?> {
  FutureOr<List<QuestionModel>?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<QuestionModel>?>, List<QuestionModel>?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<QuestionModel>?>,
                List<QuestionModel>?
              >,
              AsyncValue<List<QuestionModel>?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(PopularTagsController)
final popularTagsControllerProvider = PopularTagsControllerProvider._();

final class PopularTagsControllerProvider
    extends $AsyncNotifierProvider<PopularTagsController, Map<String, int>?> {
  PopularTagsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'popularTagsControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$popularTagsControllerHash();

  @$internal
  @override
  PopularTagsController create() => PopularTagsController();
}

String _$popularTagsControllerHash() =>
    r'6d7f437354f5d4327ca97bbe39b9e1666e8d33f7';

abstract class _$PopularTagsController
    extends $AsyncNotifier<Map<String, int>?> {
  FutureOr<Map<String, int>?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<Map<String, int>?>, Map<String, int>?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Map<String, int>?>, Map<String, int>?>,
              AsyncValue<Map<String, int>?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
