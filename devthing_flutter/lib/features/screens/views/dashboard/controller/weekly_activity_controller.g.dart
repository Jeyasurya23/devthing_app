// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weekly_activity_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(WeeklyActivityController)
final weeklyActivityControllerProvider = WeeklyActivityControllerProvider._();

final class WeeklyActivityControllerProvider
    extends
        $AsyncNotifierProvider<WeeklyActivityController, List<WeeklyActivity>> {
  WeeklyActivityControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'weeklyActivityControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$weeklyActivityControllerHash();

  @$internal
  @override
  WeeklyActivityController create() => WeeklyActivityController();
}

String _$weeklyActivityControllerHash() =>
    r'85eb1970735e31fd0226b0f54edc92ad49ffb7de';

abstract class _$WeeklyActivityController
    extends $AsyncNotifier<List<WeeklyActivity>> {
  FutureOr<List<WeeklyActivity>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<WeeklyActivity>>, List<WeeklyActivity>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<WeeklyActivity>>,
                List<WeeklyActivity>
              >,
              AsyncValue<List<WeeklyActivity>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
