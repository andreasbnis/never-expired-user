import 'dart:ui';

import '../../domain/repositories/locale_repository.dart';
import '../datasources/locale_local_datasource.dart';

class LocaleRepositoryImpl implements LocaleRepository {
  final LocaleLocalDataSource localeLocalDataSource;

  LocaleRepositoryImpl({
    required this.localeLocalDataSource,
  });

  @override
  Future<Locale?> getLocale() async {
    try {
      return await localeLocalDataSource.getLocale();
    } catch (_) {
      rethrow;
    }
  }

  @override
  Future<bool> setLocale({
    required Locale locale,
  }) async {
    try {
      return await localeLocalDataSource.setLocale(
        locale: locale,
      );
    } catch (_) {
      rethrow;
    }
  }
}
