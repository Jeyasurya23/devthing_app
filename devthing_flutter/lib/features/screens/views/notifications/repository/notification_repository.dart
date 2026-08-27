import 'package:devthing/common/model/failure.dart';
import 'package:devthing/common/network/api_endpoints.dart';
import 'package:devthing/common/network/network.dart';
import 'package:devthing/common/network/types.dart';
import 'package:devthing/features/screens/views/notifications/models/notification_model.dart';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notification_repository.g.dart';

@Riverpod(keepAlive: true)
NotificationRepository notificationRepository(Ref ref) =>
    NotificationRepository(
      networkRepository: ref.watch(networkRepositoryProvider),
    );

class NotificationRepository {
  final NetworkRepository _networkRepository;

  NotificationRepository({required this._networkRepository});

  FutureEither<List<NotificationModel>> getNotifications() async {
    final result = await _networkRepository.getRequest(
      url: ApiEndpoints.getNotification,
    );

    return result.fold((failure) => Left(failure), (response) {
      try {
        final list = (response.data as List)
            .map((e) => NotificationModel.fromJson(e))
            .toList();

        return Right(list);
      } catch (e) {
        return const Left(Failure(message: "Failed to parse notifications"));
      }
    });
  }

  FutureEither<int> getUnreadCount() async {
    final result = await _networkRepository.getRequest(
      url: ApiEndpoints.unreadCount,
    );

    return result.fold((failure) => Left(failure), (response) {
      try {
        final count = response.data['count'] as int;
        return Right(count);
      } catch (_) {
        return Left(const Failure(message: "Failed to parse unread count"));
      }
    });
  }

  FutureEither<void> markAllAsRead() async {
    final result = await _networkRepository.patchRequest(
      url: ApiEndpoints.markAllNotification,
      body: {},
    );

    return result.fold(Left.new, (_) => const Right(null));
  }

  FutureEither<void> markAsRead(int notificationId) async {
    final result = await _networkRepository.patchRequest(
      url: '${ApiEndpoints.notificationBase}/$notificationId/read',
      body: {},
    );

    return result.fold(Left.new, (_) => const Right(null));
  }
}
