import 'dart:ui';

abstract class LocaleRepository {
  Future<Locale?> getLocale();
  Future<bool> setLocale({
    required Locale locale,
  });
}
