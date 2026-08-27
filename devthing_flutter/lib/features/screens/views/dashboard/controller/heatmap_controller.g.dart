// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'heatmap_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(HeatmapController)
final heatmapControllerProvider = HeatmapControllerProvider._();

final class HeatmapControllerProvider
    extends $AsyncNotifierProvider<HeatmapController, List<HeatmapDayModel>> {
  HeatmapControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'heatmapControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$heatmapControllerHash();

  @$internal
  @override
  HeatmapController create() => HeatmapController();
}

String _$heatmapControllerHash() => r'ba67474d94e943de5c9a53a00899aa4c0799f236';

abstract class _$HeatmapController
    extends $AsyncNotifier<List<HeatmapDayModel>> {
  FutureOr<List<HeatmapDayModel>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<HeatmapDayModel>>, List<HeatmapDayModel>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<HeatmapDayModel>>,
                List<HeatmapDayModel>
              >,
              AsyncValue<List<HeatmapDayModel>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
