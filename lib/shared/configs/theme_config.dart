import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'color_config.dart';
import 'text_style_config.dart';

class ThemeConfig {
  static ThemeData get light {
    final baseTheme = ThemeData.light();

    return ThemeData(
      scaffoldBackgroundColor: const Color(0xFFFFFFFF),
      textTheme: GoogleFonts.interTextTheme(baseTheme.textTheme),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: ColorConfig.primary,
      ),
      appBarTheme: baseTheme.appBarTheme.copyWith(
        elevation: 0,
        iconTheme: const IconThemeData(
          color: Colors.black,
        ),
        titleTextStyle: TextStyleConfig.title4.copyWith(
          color: Colors.black,
        ),
        centerTitle: false,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
      ),
      dividerTheme: baseTheme.dividerTheme.copyWith(
        color: ColorConfig.divider,
        thickness: 1,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        surfaceTintColor: Colors.white,
      ),
    );
  }
}
