import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';

import 'core/networks/network_info.dart';
import 'core/observers/firebase_analytics_observer_info.dart';
import 'core/observers/firebase_crashlytics_core.dart';
import 'core/utils/bottom_sheet_info.dart';
import 'core/utils/date_picker_info.dart';
import 'core/utils/dialog_info.dart';
import 'core/utils/toast_info.dart';
import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/datasources/config_local_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/data/repositories/config_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/repositories/config_repository.dart';
import 'features/auth/domain/usecases/check_sign_in_status_use_case.dart';
import 'features/auth/domain/usecases/get_yaml_usecase.dart';
import 'features/auth/domain/usecases/sign_in_use_case.dart';
import 'features/auth/domain/usecases/sign_out_use_case.dart';
import 'features/auth/presentation/cubit/onboarding/onboarding_cubit.dart';
import 'features/auth/presentation/cubit/yaml/yaml_cubit.dart';
import 'shared/widgets/loadings/cubit/full_screen_loading/full_screen_loading_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  await _extnernal();

  await _core();

  await _shared();

  await _auth();
}

Future<void> _extnernal() async {
  // Connectivity
  sl.registerLazySingleton<Connectivity>(() {
    return Connectivity();
  });

  // FirebaseAnalytics
  sl.registerLazySingleton<FirebaseAnalytics>(() {
    return FirebaseAnalytics.instance;
  });

  // FirebaseFirestore
  sl.registerLazySingleton<FirebaseFirestore>(() {
    return FirebaseFirestore.instance;
  });

  // FirebaseAuth
  sl.registerLazySingleton<FirebaseAuth>(() {
    return FirebaseAuth.instance;
  });
}

Future<void> _core() async {
  // bottom sheet
  sl.registerLazySingleton<BottomSheetInfo>(() {
    return BottomSheetInfoImpl();
  });

  // dialog info
  sl.registerLazySingleton<DialogInfo>(() {
    return DialogInfoImpl();
  });

  // toast info
  sl.registerLazySingleton<ToastInfo>(() {
    return ToastInfoImpl();
  });

  // date picker info
  sl.registerLazySingleton<DatePickerInfo>(() {
    return DatePickerInfoImpl();
  });

  // network info
  sl.registerLazySingleton<NetworkInfo>(() {
    return NetworkInfoImpl(
      connectivity: sl(),
    );
  });

  // FirebaseAnalyticsObserverInfo
  sl.registerLazySingleton<FirebaseAnalyticsObserverInfo>(
    () => FirebaseAnalyticsObserverInfoImpl(
      analytics: sl(),
    ),
  );

  sl.registerLazySingleton<FirebaseCrashlyticsCore>(() {
    return FirebaseCrashlyticsCoreImpl();
  });
}

Future<void> _shared() async {
  // full screen loading cubit
  sl.registerFactory<FullScreenLoadingCubit>(() {
    return FullScreenLoadingCubit();
  });
}

Future<void> _auth() async {
  // data source
  sl.registerLazySingleton<AuthRemoteDataSource>(() {
    return AuthRemoteDataSourceImpl(
      firebaseAuth: sl(),
    );
  });
  sl.registerLazySingleton<ConfigLocalDataSource>(() {
    return ConfigLocalDataSourceImpl();
  });

  // repository
  sl.registerLazySingleton<AuthRepository>(() {
    return AuthRepositoryImpl(
      networkInfo: sl(),
      authRemoteDataSource: sl(),
    );
  });
  sl.registerLazySingleton<ConfigRepository>(() {
    return ConfigRepositoryImpl(
      configLocalDataSource: sl(),
    );
  });

  // use case
  sl.registerLazySingleton<CheckSignInStatusUseCase>(() {
    return CheckSignInStatusUseCase(
      authRepository: sl(),
    );
  });
  sl.registerLazySingleton<SignInUseCase>(() {
    return SignInUseCase(
      authRepository: sl(),
    );
  });
  sl.registerLazySingleton<SignOutUseCase>(() {
    return SignOutUseCase(
      authRepository: sl(),
    );
  });
  sl.registerLazySingleton<GetYamlUseCase>(() {
    return GetYamlUseCase(
      configRepository: sl(),
    );
  });

  // cubit
  sl.registerFactory<YamlCubit>(() {
    return YamlCubit(
      getYamlUseCase: sl(),
    );
  });
  sl.registerFactory<OnboardingCubit>(() {
    return OnboardingCubit();
  });
}
