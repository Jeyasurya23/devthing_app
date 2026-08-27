// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'init_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(initController)
final initControllerProvider = InitControllerProvider._();

final class InitControllerProvider
    extends $FunctionalProvider<InitController, InitController, InitController>
    with $Provider<InitController> {
  InitControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'initControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$initControllerHash();

  @$internal
  @override
  $ProviderElement<InitController> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  InitController create(Ref ref) {
    return initController(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InitController value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InitController>(value),
    );
  }
}

String _$initControllerHash() => r'2064d49067814efeeed3f527dbe2dd7d06e43289';
