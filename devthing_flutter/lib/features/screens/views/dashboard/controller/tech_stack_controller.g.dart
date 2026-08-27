// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tech_stack_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(TechStackController)
final techStackControllerProvider = TechStackControllerProvider._();

final class TechStackControllerProvider
    extends $AsyncNotifierProvider<TechStackController, List<TechStackModel>> {
  TechStackControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'techStackControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$techStackControllerHash();

  @$internal
  @override
  TechStackController create() => TechStackController();
}

String _$techStackControllerHash() =>
    r'188b707ec728e1056824b9665e95ae12f2d95f82';

abstract class _$TechStackController
    extends $AsyncNotifier<List<TechStackModel>> {
  FutureOr<List<TechStackModel>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<TechStackModel>>, List<TechStackModel>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<TechStackModel>>,
                List<TechStackModel>
              >,
              AsyncValue<List<TechStackModel>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
