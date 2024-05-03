import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'color_config.dart';

class ThemeConfig {
  static ThemeData get light {
    final baseTheme = ThemeData.light();

    return ThemeData(
      scaffoldBackgroundColor: const Color(0xFFFFFFFF),
      textTheme: GoogleFonts.nunitoSansTextTheme(baseTheme.textTheme),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: ColorConfig.primary,
      ),
      appBarTheme: baseTheme.appBarTheme.copyWith(
        color: const Color(0xFFFFFFFF),
        elevation: 0,
        iconTheme: const IconThemeData(
          color: Color(0xFF000000),
        ),
        titleTextStyle: GoogleFonts.poppins(
          color: Colors.black,
          fontSize: 22,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
