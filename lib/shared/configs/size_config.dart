import 'dart:io';

class SizeConfig {
  static double get horizontalPadding {
    if (Platform.isAndroid) {
      return 20;
    } else if (Platform.isIOS) {
      return 20;
    }

    return 20;
  }

  static double get topPadding {
    if (Platform.isAndroid) {
      return 20;
    } else if (Platform.isIOS) {
      return 20;
    }

    return 20;
  }

  static double get bottomPadding {
    if (Platform.isAndroid) {
      return 20;
    } else if (Platform.isIOS) {
      return 20;
    }

    return 20;
  }
}
