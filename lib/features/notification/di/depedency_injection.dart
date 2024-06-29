import '../../../service_locator.dart';
import '../data/datasources/notification_remota_datasource.dart';
import '../data/repositories/notification_repository_impl.dart';
import '../domain/repositories/notification_repository.dart';
import '../domain/usecases/get_notifications_usecase.dart';
import '../presentation/cubit/notifications/notifications_cubit.dart';

class NotificationDI {
  static void init() {
    // data sources
    _injectDataSources();

    // repositories
    _injectRepositories();

    // use cases
    _injectUseCases();

    // cubits
    _injectCubits();
  }

  static void _injectDataSources() {
    sl.registerLazySingleton<NotificationRemoteDataSource>(() {
      return NotificationRemoteDataSourceImpl(
        firebaseFirestore: sl(),
        firebaseAuth: sl(),
      );
    });
  }

  static void _injectRepositories() {
    sl.registerLazySingleton<NotificationRepository>(() {
      return NotificationRepositoryImpl(
        networkInfo: sl(),
        notificationRemoteDataSource: sl(),
      );
    });
  }

  static void _injectUseCases() {
    sl.registerLazySingleton<GetNotificationUseCase>(() {
      return GetNotificationUseCase(
        notificationRepository: sl(),
      );
    });
  }

  static void _injectCubits() {
    sl.registerFactory<NotificationsCubit>(() {
      return NotificationsCubit(
        getNotificationUseCase: sl(),
      );
    });
  }
}
