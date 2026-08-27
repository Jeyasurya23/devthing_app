// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PrivacyPolicyController)
final privacyPolicyControllerProvider = PrivacyPolicyControllerProvider._();

final class PrivacyPolicyControllerProvider
    extends
        $AsyncNotifierProvider<PrivacyPolicyController, PrivacyPolicyModel?> {
  PrivacyPolicyControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'privacyPolicyControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$privacyPolicyControllerHash();

  @$internal
  @override
  PrivacyPolicyController create() => PrivacyPolicyController();
}

String _$privacyPolicyControllerHash() =>
    r'69f2dfb81244ce5a2929f340d3d44f624a432296';

abstract class _$PrivacyPolicyController
    extends $AsyncNotifier<PrivacyPolicyModel?> {
  FutureOr<PrivacyPolicyModel?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<PrivacyPolicyModel?>, PrivacyPolicyModel?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<PrivacyPolicyModel?>, PrivacyPolicyModel?>,
              AsyncValue<PrivacyPolicyModel?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(TermsController)
final termsControllerProvider = TermsControllerProvider._();

final class TermsControllerProvider
    extends $AsyncNotifierProvider<TermsController, TermsAndConditionsModel?> {
  TermsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'termsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$termsControllerHash();

  @$internal
  @override
  TermsController create() => TermsController();
}

String _$termsControllerHash() => r'3ff627e4b78edfea4b0072fb94305d38ab4cf714';

abstract class _$TermsController
    extends $AsyncNotifier<TermsAndConditionsModel?> {
  FutureOr<TermsAndConditionsModel?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<TermsAndConditionsModel?>,
              TermsAndConditionsModel?
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<TermsAndConditionsModel?>,
                TermsAndConditionsModel?
              >,
              AsyncValue<TermsAndConditionsModel?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
