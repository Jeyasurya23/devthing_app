// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'flutter_secure_storage_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(flutterSecureStorageService)
final flutterSecureStorageServiceProvider =
    FlutterSecureStorageServiceProvider._();

final class FlutterSecureStorageServiceProvider
    extends
        $FunctionalProvider<
          FlutterSecureStorageService,
          FlutterSecureStorageService,
          FlutterSecureStorageService
        >
    with $Provider<FlutterSecureStorageService> {
  FlutterSecureStorageServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'flutterSecureStorageServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$flutterSecureStorageServiceHash();

  @$internal
  @override
  $ProviderElement<FlutterSecureStorageService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FlutterSecureStorageService create(Ref ref) {
    return flutterSecureStorageService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FlutterSecureStorageService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FlutterSecureStorageService>(value),
    );
  }
}

String _$flutterSecureStorageServiceHash() =>
    r'7a27c96c695b43e94c68b76e32de56b018147e07';
