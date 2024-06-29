part of 'notifications_cubit.dart';

sealed class NotificationsState extends Equatable {
  const NotificationsState();

  @override
  List<Object?> get props => [];
}

final class NotificationsInitial extends NotificationsState {}

final class NotificationsLoading extends NotificationsState {}

final class NotificationsLoaded extends NotificationsState {
  final List<NotificationEntity> notifications;
  final int limit;
  final String? lastProductId;

  const NotificationsLoaded({
    required this.notifications,
    required this.limit,
    required this.lastProductId,
  });

  NotificationsLoaded copyWith({
    List<NotificationEntity>? notifications,
    int? limit,
    String? lastProductId,
  }) {
    return NotificationsLoaded(
      notifications: notifications ?? this.notifications,
      limit: limit ?? this.limit,
      lastProductId: lastProductId ?? this.lastProductId,
    );
  }

  @override
  List<Object?> get props => [
        notifications,
        limit,
        lastProductId,
      ];
}

final class NotificationsError extends NotificationsState {
  final Object error;

  const NotificationsError({
    required this.error,
  });

  @override
  List<Object> get props => [error];
}
