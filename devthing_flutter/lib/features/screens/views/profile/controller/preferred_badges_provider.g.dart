// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'preferred_badges_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PreferredBadges)
final preferredBadgesProvider = PreferredBadgesProvider._();

final class PreferredBadgesProvider
    extends $AsyncNotifierProvider<PreferredBadges, List<String>> {
  PreferredBadgesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'preferredBadgesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$preferredBadgesHash();

  @$internal
  @override
  PreferredBadges create() => PreferredBadges();
}

String _$preferredBadgesHash() => r'73e86ed2a92097fed6e14febb00a8f6ee8b01654';

abstract class _$PreferredBadges extends $AsyncNotifier<List<String>> {
  FutureOr<List<String>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<String>>, List<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<String>>, List<String>>,
              AsyncValue<List<String>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
