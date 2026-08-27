// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'achievements_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AchievementsController)
final achievementsControllerProvider = AchievementsControllerProvider._();

final class AchievementsControllerProvider
    extends
        $AsyncNotifierProvider<AchievementsController, List<AchievementModel>> {
  AchievementsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'achievementsControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$achievementsControllerHash();

  @$internal
  @override
  AchievementsController create() => AchievementsController();
}

String _$achievementsControllerHash() =>
    r'e95be950fa030ddab2b4e426b2884d10384e4b7f';

abstract class _$AchievementsController
    extends $AsyncNotifier<List<AchievementModel>> {
  FutureOr<List<AchievementModel>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<AchievementModel>>, List<AchievementModel>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<AchievementModel>>,
                List<AchievementModel>
              >,
              AsyncValue<List<AchievementModel>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
