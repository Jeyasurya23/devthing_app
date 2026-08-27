// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'level_tiers_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LevelTiersController)
final levelTiersControllerProvider = LevelTiersControllerProvider._();

final class LevelTiersControllerProvider
    extends $AsyncNotifierProvider<LevelTiersController, List<LevelTierModel>> {
  LevelTiersControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'levelTiersControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$levelTiersControllerHash();

  @$internal
  @override
  LevelTiersController create() => LevelTiersController();
}

String _$levelTiersControllerHash() =>
    r'c365971a77c6d1d04091d67db0a8d72403cf9246';

abstract class _$LevelTiersController
    extends $AsyncNotifier<List<LevelTierModel>> {
  FutureOr<List<LevelTierModel>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<LevelTierModel>>, List<LevelTierModel>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<LevelTierModel>>,
                List<LevelTierModel>
              >,
              AsyncValue<List<LevelTierModel>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
