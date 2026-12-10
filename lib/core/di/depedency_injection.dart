import '../security/device_session_service.dart';
import '../security/pin_service.dart';
import '../../features/temp_barcode/temp_barcode_repository.dart';
import '../space/space_service.dart';
import '../../features/document/data/document_repository.dart';
import '../notifications/expiry_reminder_service.dart';
import '../../service_locator.dart';
import '../networks/network_info.dart';
import '../notifications/firebase_messaging_info.dart';
import '../notifications/local_notification_info.dart';
import '../observers/firebase_analytics_observer_info.dart';
import '../observers/firebase_crashlytics_core.dart';
import '../utils/bottom_sheet_info.dart';
import '../utils/date_picker_info.dart';
import '../utils/dialog_info.dart';
import '../utils/directory_info.dart';
import '../utils/image_compress_info.dart';
import '../utils/local_picker_info.dart';
import '../utils/open_app_info.dart';
import '../region/region_service.dart';
import '../utils/toast_info.dart';

class CoreDI {
  static Future<void> init() async {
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

    // image picker info
    sl.registerLazySingleton<LocalPickerInfo>(() {
      return LocalPickerInfoImpl(
        imagePicker: sl(),
      );
    });

    // directory info
    sl.registerLazySingleton<DirectoryInfo>(() {
      return const DirectoryInfoImpl();
    });

    // image compress info
    sl.registerLazySingleton<ImageCompressInfo>(() {
      return ImageCompressInfoImpl(
        directoryInfo: sl(),
      );
    });

    // firebase messaging info
    sl.registerLazySingleton<FirebaseMessagingInfo>(() {
      return FirebaseMessagingInfoImpl(
        firebaseMessaging: sl(),
        localNotificationInfo: sl(),
      );
    });

    // local notification info
    sl.registerLazySingleton<LocalNotificationInfo>(() {
      return LocalNotificationInfoImpl(
        flutterLocalNotificationsPlugin: sl(),
      );
    });

    // pengingat kedaluwarsa
    sl.registerLazySingleton<ExpiryReminderService>(() {
      return ExpiryReminderService(
        plugin: sl(),
        sharedPreferences: sl(),
      );
    });

    // dokumen (SIM/STNK/Paspor)
    sl.registerLazySingleton<DocumentRepository>(() {
      return DocumentRepository(
        firebaseFirestore: sl(),
        firebaseAuth: sl(),
      );
    });

    // ruang aktif (Pribadi / UMKM)
    sl.registerLazySingleton<SpaceService>(() {
      return SpaceService(sharedPreferences: sl());
    });

    // barcode sementara UMKM
    sl.registerLazySingleton<TempBarcodeRepository>(() {
      return TempBarcodeRepository(
        firebaseFirestore: sl(),
        firebaseAuth: sl(),
      );
    });

    // keamanan: satu perangkat aktif & PIN aplikasi
    sl.registerLazySingleton<DeviceSessionService>(() {
      return DeviceSessionService(sharedPreferences: sl());
    });
    sl.registerLazySingleton<PinService>(() {
      return PinService(sharedPreferences: sl());
    });

    // wilayah pengguna (kecamatan) untuk rekap tren
    sl.registerLazySingleton<RegionService>(() => RegionService());

    // open app info
    sl.registerLazySingleton<OpenAppInfo>(() {
      return const OpenAppInfoImpl();
    });
  }
}
