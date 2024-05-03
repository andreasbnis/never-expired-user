import 'dart:ui';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/observers/logger.dart';

abstract class LocaleLocalDataSource {
  Future<Locale?> getLocale();
  Future<bool> setLocale({
    required Locale locale,
  });
}

class LocaleLocalDataSourceImpl implements LocaleLocalDataSource {
  final SharedPreferences sharedPreferences;

  const LocaleLocalDataSourceImpl({
    required this.sharedPreferences,
  });

  String get languageCodeKey {
    return 'language-code';
  }

  @override
  Future<Locale?> getLocale() async {
    try {
      Logger.info('getLocale');

      final result = sharedPreferences.getString(languageCodeKey);
      Logger.success('getLocale result: $result');

      if (result == null) {
        return null;
      }

      return Locale(result);
    } catch (error) {
      Logger.error('getLocale error: $error');

      rethrow;
    }
  }

  @override
  Future<bool> setLocale({
    required Locale locale,
  }) async {
    try {
      Logger.info('setLocale');

      final result = await sharedPreferences.setString(
        languageCodeKey,
        locale.languageCode,
      );

      Logger.success('setLocale result: $result');

      return result;
    } catch (error) {
      Logger.error('setLocale error: $error');

      rethrow;
    }
  }
}
