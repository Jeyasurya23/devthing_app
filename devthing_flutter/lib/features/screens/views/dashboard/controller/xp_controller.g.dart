// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'xp_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(XpController)
final xpControllerProvider = XpControllerProvider._();

final class XpControllerProvider
    extends $AsyncNotifierProvider<XpController, XpModel?> {
  XpControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'xpControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$xpControllerHash();

  @$internal
  @override
  XpController create() => XpController();
}

String _$xpControllerHash() => r'779caa6918f9069e87024877dfd55a18b9b649c1';

abstract class _$XpController extends $AsyncNotifier<XpModel?> {
  FutureOr<XpModel?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<XpModel?>, XpModel?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<XpModel?>, XpModel?>,
              AsyncValue<XpModel?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
