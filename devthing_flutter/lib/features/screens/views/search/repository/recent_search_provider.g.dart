// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recent_search_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RecentSearch)
final recentSearchProvider = RecentSearchProvider._();

final class RecentSearchProvider
    extends $NotifierProvider<RecentSearch, List<String>> {
  RecentSearchProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recentSearchProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recentSearchHash();

  @$internal
  @override
  RecentSearch create() => RecentSearch();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<String>>(value),
    );
  }
}

String _$recentSearchHash() => r'e80ca09cfef39d564b14b51135553489f08f3c62';

abstract class _$RecentSearch extends $Notifier<List<String>> {
  List<String> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<String>, List<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<String>, List<String>>,
              List<String>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
