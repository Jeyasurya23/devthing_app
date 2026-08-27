import 'package:devthing/features/screens/views/settings/models/privacy_policy_model.dart';
import 'package:devthing/features/screens/views/settings/models/terms_and_conditions_model.dart';
import 'package:devthing/features/screens/views/settings/repository/settings_repo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'settings_controller.g.dart';

@riverpod
class PrivacyPolicyController extends _$PrivacyPolicyController {
  @override
  FutureOr<PrivacyPolicyModel?> build() => null;

  Future<void> getPrivacyPolicy() async {
    state = const AsyncLoading();

    final result = await ref
        .read(settingsRepositoryProvider)
        .getPrivacyPolicy();

    result.fold(
      (failure) => state = AsyncError(failure, StackTrace.current),
      (data) => state = AsyncData(data),
    );
  }
}

@riverpod
class TermsController extends _$TermsController {
  @override
  FutureOr<TermsAndConditionsModel?> build() => null;

  Future<void> getTermsAndConditions() async {
    state = const AsyncLoading();

    final result = await ref
        .read(settingsRepositoryProvider)
        .getTermsAndConditions();

    result.fold(
      (failure) => state = AsyncError(failure, StackTrace.current),
      (data) => state = AsyncData(data),
    );
  }
}