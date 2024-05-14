import 'package:flutter/material.dart';

class ColorConfig {
  static const Color main = Color(0xFF102565);
  static const Color primary = Color(0xFF65D5A7);
  static const Color secondary = Color(0xFF50C8A0);
  static const Color black1 = Color(0xFF060606);
  static const Color black2 = Color(0xFF282828);
  static const Color black3 = Color(0xFF505050);
  static const Color textGrey1 = Color(0xFFB7B7B7);
  static const Color textGrey2 = Color(0xFFAEAEAE);
  static const Color textGrey3 = Color(0xFF828282);
  static const Color divider = Color(0xFFE0E0E0);
  static const Color redError = Color(0xFFFF7070);
  static const Color greenSuccess = Color(0xFF5BDC68);
  static const Color yellowPending = Color(0xFFEAD414);
  static const Color tableHeader = Color(0xFFF6F6F6);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [
      primary,
      secondary,
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static Color disable = Colors.grey.withOpacity(0.2);
  static const Color blue = Color(0xFF516EC9);
}
