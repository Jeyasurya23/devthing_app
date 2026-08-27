// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CurrentAuth)
final currentAuthProvider = CurrentAuthProvider._();

final class CurrentAuthProvider extends $NotifierProvider<CurrentAuth, Auth?> {
  CurrentAuthProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentAuthProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentAuthHash();

  @$internal
  @override
  CurrentAuth create() => CurrentAuth();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Auth? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Auth?>(value),
    );
  }
}

String _$currentAuthHash() => r'793b0b8e6144225d0767b96be8ffdbf47121a809';

abstract class _$CurrentAuth extends $Notifier<Auth?> {
  Auth? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Auth?, Auth?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Auth?, Auth?>,
              Auth?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
