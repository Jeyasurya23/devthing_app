import 'package:devthing/common/model/failure.dart';
import 'package:devthing/common/network/api_endpoints.dart';
import 'package:devthing/common/network/network.dart';
import 'package:devthing/common/network/types.dart';
import 'package:devthing/features/screens/views/settings/models/privacy_policy_model.dart';
import 'package:devthing/features/screens/views/settings/models/terms_and_conditions_model.dart';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'settings_repo.g.dart';

@Riverpod(keepAlive: true)
SettingsRepository settingsRepository(Ref ref) =>
    SettingsRepository(networkRepository: ref.watch(networkRepositoryProvider));

class SettingsRepository {
  final NetworkRepository _networkRepository;

  SettingsRepository({required this._networkRepository});

  FutureEither<PrivacyPolicyModel> getPrivacyPolicy() async {
    final result = await _networkRepository.getRequest(
      url: ApiEndpoints.privacyPolicy,
    );

    return result.fold(
      (failure) => Left(failure),
      (response) {
        try {
          return Right(PrivacyPolicyModel.fromJson(response.data));
        } catch (_) {
          return Left(const Failure(message: "Failed to parse privacy policy"));
        }
      },
    );
  }

  FutureEither<TermsAndConditionsModel> getTermsAndConditions() async {
    final result = await _networkRepository.getRequest(
      url: ApiEndpoints.terms,
    );

    return result.fold(
      (failure) => Left(failure),
      (response) {
        try {
          return Right(TermsAndConditionsModel.fromJson(response.data));
        } catch (_) {
          return Left(const Failure(message: "Failed to parse terms"));
        }
      },
    );
  }
}