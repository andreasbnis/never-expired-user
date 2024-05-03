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
import 'shared/widgets/loadings/cubit/full_screen_loading/full_screen_loading_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  await _extnernal();

  await _core();

  await _shared();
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
