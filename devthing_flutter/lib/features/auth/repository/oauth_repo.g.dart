// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'oauth_repo.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(oAuthRepo)
final oAuthRepoProvider = OAuthRepoProvider._();

final class OAuthRepoProvider
    extends $FunctionalProvider<OAuthRepo, OAuthRepo, OAuthRepo>
    with $Provider<OAuthRepo> {
  OAuthRepoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'oAuthRepoProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$oAuthRepoHash();

  @$internal
  @override
  $ProviderElement<OAuthRepo> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  OAuthRepo create(Ref ref) {
    return oAuthRepo(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OAuthRepo value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OAuthRepo>(value),
    );
  }
}

String _$oAuthRepoHash() => r'4db5372ba55bebfaf68b8fdcfc324bfd525a8c51';
