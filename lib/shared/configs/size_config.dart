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

  static double get verticalPadding {
    if (Platform.isAndroid) {
      return 20;
    } else if (Platform.isIOS) {
      return 20;
    }

    return 20;
  }
}
