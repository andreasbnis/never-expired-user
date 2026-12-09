import 'package:flutter/foundation.dart';

import 'logger.dart';

/// Pencatat error aplikasi.
///
/// Firebase Crashlytics dilepas karena komponennya hilang di build rilis
/// dan membuat aplikasi macet di layar putih saat dibuka. Error kini
/// hanya dicatat ke log.
abstract class FirebaseCrashlyticsCore {
  Future<void> init();
}

class FirebaseCrashlyticsCoreImpl implements FirebaseCrashlyticsCore {
  @override
  Future<void> init() async {
    FlutterError.onError = (errorDetails) {
      FlutterError.presentError(errorDetails);
      Logger.error('FlutterError: ${errorDetails.exceptionAsString()}');
    };

    PlatformDispatcher.instance.onError = (error, stack) {
      Logger.error('Uncaught error: $error');
      return true;
    };
  }
}
