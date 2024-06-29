import '../../../../core/usecases/usecase.dart';
import '../entities/notification_entity.dart';
import '../repositories/notification_repository.dart';

class GetNotificationUseCase
    extends UseCase<List<NotificationEntity>, GetNotificationUseCaseParams> {
  final NotificationRepository notificationRepository;

  GetNotificationUseCase({
    required this.notificationRepository,
  });

  @override
  Future<List<NotificationEntity>> call(
      GetNotificationUseCaseParams params) async {
    return await notificationRepository.getNotifications(
      limit: params.limit,
      startFromId: params.startFromId,
    );
  }
}

class GetNotificationUseCaseParams {
  final int limit;
  final String? startFromId;

  GetNotificationUseCaseParams({
    required this.limit,
    this.startFromId,
  });
}
