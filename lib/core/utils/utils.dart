import 'package:flutter/services.dart';

class Utils {
  static Future<bool> copyToClipboard({required String text}) async {
    try {
      await Clipboard.setData(ClipboardData(text: text));

      return true;
    } catch (e) {
      rethrow;
    }
  }

  static Color get randomColor {
    final List<Color> colors = [
      const Color(0xFFE57373),
      const Color(0xFFF06292),
      const Color(0xFFBA68C8),
      const Color(0xFF9575CD),
      const Color(0xFF7986CB),
      const Color(0xFF64B5F6),
      const Color(0xFF4FC3F7),
      const Color(0xFF4DD0E1),
      const Color(0xFF4DB6AC),
      const Color(0xFF81C784),
      const Color(0xFFAED581),
      const Color(0xFFFF8A65),
      const Color(0xFFD4E157),
      const Color(0xFFFFD54F),
      const Color(0xFFFFB74D),
      const Color(0xFFA1887F),
      const Color(0xFF90A4AE),
    ];

    return colors[DateTime.now().microsecond % colors.length];
  }
}
