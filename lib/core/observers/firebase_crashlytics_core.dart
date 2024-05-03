import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

abstract class FirebaseCrashlyticsCore {
  Future<void> init();
}

class FirebaseCrashlyticsCoreImpl implements FirebaseCrashlyticsCore {
  @override
  Future<void> init() async {
    FlutterError.onError = (errorDetails) {
      FirebaseCrashlytics.instance.recordFlutterError(errorDetails);
    };

    // Pass all uncaught errors from the framework to Crashlytics.
    PlatformDispatcher.instance.onError = (error, stack) {
      FirebaseCrashlytics.instance.recordError(
        error,
        stack,
        fatal: true,
      );

      return true;
    };
  }
}
