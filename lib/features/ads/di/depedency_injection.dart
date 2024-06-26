import '../../../service_locator.dart';
import '../data/datasources/ads_remote_datasource.dart';
import '../data/repositories/ads_repository_impl.dart';
import '../domain/repositories/ads_repository.dart';
import '../domain/usecases/get_ads_usecase.dart';
import '../presentation/cubit/ads/ads_cubit.dart';

class AdsDI {
  static void init() {
    // data sources
    _registerDataSources();

    // repositories
    _registerRepositories();

    // use cases
    _registerUseCases();

    // cubits
    _registerCubits();
  }

  static void _registerDataSources() {
    sl.registerLazySingleton<AdsRemoteDataSource>(() {
      return AdsRemoteDatasourceImpl(
        firebaseFirestore: sl(),
      );
    });
  }

  static void _registerRepositories() {
    sl.registerLazySingleton<AdsRepository>(() {
      return AdsRepositoryImpl(
        networkInfo: sl(),
        adsRemoteDataSource: sl(),
      );
    });
  }

  static void _registerUseCases() {
    sl.registerLazySingleton<GetAdsUseCase>(() {
      return GetAdsUseCase(
        adsRepository: sl(),
      );
    });
  }

  static void _registerCubits() {
    sl.registerFactory<AdsCubit>(() {
      return AdsCubit(
        getAdsUseCase: sl(),
      );
    });
  }
}
