import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/notification_entity.dart';
import '../../../domain/usecases/get_notifications_usecase.dart';

part 'notifications_state.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  final GetNotificationUseCase getNotificationUseCase;

  NotificationsCubit({
    required this.getNotificationUseCase,
  }) : super(NotificationsInitial());

  int limit = 15;

  void init() {
    emit(NotificationsInitial());
  }

  Future<void> getNotifications() async {
    try {
      emit(NotificationsLoading());

      final notifications = await getNotificationUseCase.call(
        GetNotificationUseCaseParams(
          limit: limit,
          startFromId: null,
        ),
      );

      emit(NotificationsLoaded(
        notifications: notifications,
        limit: limit,
        lastProductId: notifications.isEmpty ? null : notifications.last.id,
      ));
    } catch (error) {
      emit(NotificationsError(error: error));
    }
  }

  Future<List<NotificationEntity>> loadMore({
    String? lastProductId,
  }) async {
    try {
      final testimonials = await getNotificationUseCase(
        GetNotificationUseCaseParams(
          limit: limit,
          startFromId: lastProductId,
        ),
      );

      return testimonials;
    } catch (_) {
      rethrow;
    }
  }

  void setState(NotificationsState state) {
    emit(state);
  }
}
