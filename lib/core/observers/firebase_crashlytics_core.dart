import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

import 'logger.dart';

/// Pencatat error aplikasi ke Firebase Crashlytics.
///
/// Dibuat "aman": bila Crashlytics gagal dimuat (pernah terjadi di build
/// rilis dan membuat aplikasi macet di layar putih), aplikasi tetap jalan
/// dan error hanya dicatat ke log. Jangan pernah membiarkan pencatat error
/// menghentikan aplikasi.
abstract class FirebaseCrashlyticsCore {
  Future<void> init();
}

class FirebaseCrashlyticsCoreImpl implements FirebaseCrashlyticsCore {
  @override
  Future<void> init() async {
    FirebaseCrashlytics? crashlytics;
    try {
      crashlytics = FirebaseCrashlytics.instance;
      await crashlytics
          .setCrashlyticsCollectionEnabled(true)
          .timeout(const Duration(seconds: 3));
    } catch (e) {
      crashlytics = null;
      Logger.error('Crashlytics tidak aktif: $e');
    }

    FlutterError.onError = (errorDetails) {
      FlutterError.presentError(errorDetails);
      Logger.error('FlutterError: ${errorDetails.exceptionAsString()}');
      try {
        crashlytics?.recordFlutterFatalError(errorDetails);
      } catch (_) {}
    };

    PlatformDispatcher.instance.onError = (error, stack) {
      Logger.error('Uncaught error: $error');
      try {
        crashlytics?.recordError(error, stack, fatal: true);
      } catch (_) {}
      return true;
    };
  }
}
