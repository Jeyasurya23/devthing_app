import 'package:devthing/features/auth/model/auth_model.dart';
import 'package:devthing/features/auth/model/signup_response_model.dart';
import 'package:devthing/features/auth/model/user_model.dart';
import 'package:devthing/common/network/auth_api_endpoints.dart';
import 'package:devthing/common/model/failure.dart';
import 'package:devthing/common/network/network.dart';
import 'package:devthing/common/network/types.dart';
import 'package:devthing/features/screens/views/dashboard/models/contribution_model.dart';
import 'package:devthing/features/screens/views/dashboard/models/heatmap_day_model.dart';
import 'package:devthing/features/screens/views/dashboard/models/tech_stack_model.dart';
import 'package:devthing/features/screens/views/dashboard/models/weekly_activity_model.dart';
import 'package:devthing/features/screens/views/dashboard/models/xp_model.dart';
import 'package:devthing/features/screens/views/progress/models/achievement_model.dart';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'auth_repo.g.dart';

@Riverpod(keepAlive: true)
AuthRepo authRepo(Ref ref) =>
    AuthRepo(networkRepository: ref.watch(networkRepositoryProvider));

class AuthRepo {
  final NetworkRepository _networkRepository;

  AuthRepo({required this._networkRepository});

  FutureEither<Auth> login({
    required String email,
    required String password,
  }) async {
    final body = {"email": email, "password": password};

    final result = await _networkRepository.postRequest(
      url: AuthEndpoints.login,
      body: body,
    );

    return result.fold(
      (failure) {
        //handle failure
        return Left(failure);
      },
      (response) {
        //handle response
        try {
          final data = Auth.fromJson(response.data);
          return Right(data);
        } catch (e) {
          return Left(Failure(message: "Failed to parse response"));
        }
      },
    );
  }

  FutureEither<SignupResponseModel> signup({
    required String fullName,
    required String username,
    required String email,
    required String password,
    required String description,
    required List<String> techStacks,
  }) async {
    final body = {
      "fullName": fullName,
      "username": username,
      "email": email,
      "password": password,
      "description": description,
      "techStacks": techStacks,
    };

    final result = await _networkRepository.postRequest(
      url: AuthEndpoints.signup,
      body: body,
    );

    return result.fold(
      (failure) {
        //handle failure
        return Left(failure);
      },
      (response) {
        //handle response
        try {
          final data = SignupResponseModel.fromJson(response.data);
          return Right(data);
        } catch (e) {
          return Left(Failure(message: "Failed to parse response"));
        }
      },
    );
  }

  FutureEither<void> registerDevice({
    required String token,
    required String platform,
  }) async {
    final result = await _networkRepository.postRequest(
      url: AuthEndpoints.registerDevice,
      body: {"token": token, "platform": platform},
    );
    return result.fold(Left.new, (_) => const Right(null));
  }

  FutureEither<void> unregisterDevice(String token) async {
    final result = await _networkRepository.deleteRequest(
      url: AuthEndpoints.unregisterDevice,
      body: {"token": token},
    );
    return result.fold(Left.new, (_) => const Right(null));
  }

  FutureEither<Auth> refreshToken({required String refreshToken}) async {
    final result = await _networkRepository.postRequest(
      url: AuthEndpoints.refreshToken,
      body: {"refreshToken": refreshToken},
    );

    return result.fold((failure) => Left(failure), (response) {
      try {
        return Right(Auth.fromJson(response.data));
      } catch (e) {
        return Left(Failure(message: 'Failed to parse response'));
      }
    });
  }

  FutureEither<User> me() async {
    final result = await _networkRepository.getRequest(url: AuthEndpoints.me);

    return result.fold(
      (failure) {
        return Left(failure);
      },
      (response) {
        try {
          return Right(User.fromJson(response.data));
        } catch (_) {
          return Left(const Failure(message: "Failed to parse user"));
        }
      },
    );
  }

  FutureEither<User> getUserById(int id) async {
    final result = await _networkRepository.getRequest(
      url: AuthEndpoints.userById(id),
    );

    return result.fold((failure) => Left(failure), (response) {
      try {
        return Right(User.fromJson(response.data));
      } catch (_) {
        return Left(const Failure(message: "Failed to parse user"));
      }
    });
  }

  FutureEither<List<String>> updatePinnedBadges(List<String> codes) async {
    final result = await _networkRepository.putRequest(
      url: AuthEndpoints.updatePinnedBadges,
      body: {'codes': codes},
    );
    return result.fold((failure) => Left(failure), (response) {
      try {
        final list = List<String>.from(response.data as List);
        return Right(list);
      } catch (_) {
        return Left(const Failure(message: 'Failed to parse pinned badges'));
      }
    });
  }

  FutureEither<User> updateProfile(User user) async {
    final body = user.toJson();

    final result = await _networkRepository.putRequest(
      url: AuthEndpoints.updateProfile,
      body: body,
    );

    return result.fold(
      (failure) {
        return Left(failure);
      },
      (response) {
        try {
          return Right(User.fromJson(response.data));
        } catch (_) {
          return Left(const Failure(message: "Failed to parse user"));
        }
      },
    );
  }

  FutureEither<void> verifyEmail({
    required String email,
    required String otp,
  }) async {
    final body = {"email": email, "verificationCode": otp};
    final result = await _networkRepository.postRequest(
      url: AuthEndpoints.verify,
      body: body,
    );

    return result.fold(Left.new, (_) => const Right(null));
  }

  FutureEither<void> reactivateAccount({
    required String email,
    required String password,
  }) async {
    final body = {"email": email, "password": password};

    final result = await _networkRepository.patchRequest(
      url: AuthEndpoints.reactivate,
      body: body,
    );

    return result.fold(Left.new, (_) => const Right(null));
  }

  FutureEither<void> resendVerificationEmail(String email) async {
    final body = {"email": email};

    final result = await _networkRepository.postRequest(
      url: AuthEndpoints.resend,
      body: body,
    );

    return result.fold(Left.new, (_) => const Right(null));
  }

  FutureEither<void> changeEmail({
    required String newEmail,
    required String password,
  }) async {
    final body = {"newEmail": newEmail, "password": password};

    final result = await _networkRepository.patchRequest(
      url: AuthEndpoints.changeEmail,
      body: body,
    );

    return result.fold(Left.new, (_) => const Right(null));
  }

  FutureEither<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    final body = {"oldPassword": oldPassword, "newPassword": newPassword};

    final result = await _networkRepository.patchRequest(
      url: AuthEndpoints.changePassword,
      body: body,
    );

    return result.fold(Left.new, (_) => const Right(null));
  }

  FutureEither<void> forgotPassword({required String email}) async {
    final result = await _networkRepository.postRequest(
      url: AuthEndpoints.forgotPassword,
      body: {"email": email},
    );

    return result.fold(Left.new, (_) => const Right(null));
  }

  FutureEither<void> resetPassword({
    required String email,
    required String otp,
    required String newPassword,
  }) async {
    final result = await _networkRepository.postRequest(
      url: AuthEndpoints.resetPassword,
      body: {"email": email, "otp": otp, "newPassword": newPassword},
    );

    return result.fold(Left.new, (_) => const Right(null));
  }

  FutureEither<void> deactivateAccount(String password) async {
    final result = await _networkRepository.patchRequest(
      url: AuthEndpoints.deactivate,
      body: {"password": password},
    );

    return result.fold(Left.new, (_) => const Right(null));
  }

  FutureEither<void> deleteAccount(String password) async {
    final result = await _networkRepository.deleteRequest(
      url: AuthEndpoints.delete,
      body: {"password": password},
    );

    return result.fold(Left.new, (_) => const Right(null));
  }

  FutureEither<XpModel> getMyXp() async {
    final result = await _networkRepository.getRequest(url: '/api/users/me/xp');

    return result.fold((failure) => Left(failure), (response) {
      try {
        return Right(XpModel.fromJson(response.data));
      } catch (_) {
        return Left(const Failure(message: "Failed to parse XP"));
      }
    });
  }

  FutureEither<List<AchievementModel>> getMyAchievements() async {
    final result = await _networkRepository.getRequest(
      url: '/api/users/me/achievements',
    );

    return result.fold((failure) => Left(failure), (response) {
      try {
        final list = (response.data as List)
            .map((e) => AchievementModel.fromJson(e))
            .toList();
        return Right(list);
      } catch (_) {
        return Left(const Failure(message: "Failed to parse achievements"));
      }
    });
  }

  FutureEither<List<TechStackModel>> getMyTechStacks() async {
    final result = await _networkRepository.getRequest(
      url: '/api/users/me/tech-stacks',
    );

    return result.fold((failure) => Left(failure), (response) {
      try {
        final list = (response.data as List)
            .map((e) => TechStackModel.fromJson(e))
            .toList();
        return Right(list);
      } catch (_) {
        return Left(const Failure(message: "Failed to parse tech stacks"));
      }
    });
  }

  FutureEither<List<WeeklyActivity>> getMyWeeklyActivity() async {
    final result = await _networkRepository.getRequest(
      url: '/api/users/me/weekly-activity',
    );
    return result.fold((failure) => Left(failure), (response) {
      try {
        final list = (response.data as List)
            .map((e) => WeeklyActivity.fromJson(e))
            .toList();
        return Right(list);
      } catch (_) {
        return Left(const Failure(message: "Failed to parse weekly activity"));
      }
    });
  }

  FutureEither<List<HeatmapDayModel>> getMyHeatmap({
    required int year,
    required int month,
  }) async {
    final result = await _networkRepository.getRequest(
      url: '/api/users/me/heatmap?year=$year&month=$month',
    );
    return result.fold((failure) => Left(failure), (response) {
      try {
        final list = (response.data as List)
            .map((e) => HeatmapDayModel.fromJson(e))
            .toList();
        return Right(list);
      } catch (_) {
        return Left(const Failure(message: "Failed to parse heatmap"));
      }
    });
  }

  FutureEither<ContributionData> getMyDayDetail(String date) async {
    final result = await _networkRepository.getRequest(
      url: '/api/users/me/heatmap/day?date=$date',
    );
    return result.fold((failure) => Left(failure), (response) {
      try {
        return Right(ContributionData.fromJson(response.data));
      } catch (_) {
        return Left(const Failure(message: "Failed to parse day detail"));
      }
    });
  }
}
