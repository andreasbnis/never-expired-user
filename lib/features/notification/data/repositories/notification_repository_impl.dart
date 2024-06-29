import '../../../../core/errors/exception.dart';
import '../../../../core/networks/network_info.dart';
import '../../domain/entities/notification_entity.dart';
import '../../domain/repositories/notification_repository.dart';
import '../datasources/notification_remota_datasource.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final NetworkInfo networkInfo;
  final NotificationRemoteDataSource notificationRemoteDataSource;

  NotificationRepositoryImpl({
    required this.networkInfo,
    required this.notificationRemoteDataSource,
  });

  @override
  Future<List<NotificationEntity>> getNotifications({
    required int limit,
    String? startFromId,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await notificationRemoteDataSource.getNotifications(
          limit: limit,
          startFromId: startFromId,
        );

        return result;
      } catch (error) {
        throw ServerException(
          code: error,
        );
      }
    } else {
      throw const NetworkException();
    }
  }
}
