import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/usecases/usecase.dart';
import '../../../../../shared/extensions/locale_parsing.dart';
import '../../../domain/usecases/get_locale_usecase.dart';
import '../../../domain/usecases/set_locale_usecase.dart';

part 'locale_state.dart';

class LocaleCubit extends Cubit<LocaleState> {
  final GetLocaleUseCase getLocaleUseCase;
  final SetLocaleUseCase setLocaleUseCase;

  LocaleCubit({
    required this.getLocaleUseCase,
    required this.setLocaleUseCase,
  }) : super(const LocaleState());

  Future<void> init() async {
    try {
      Locale? locale = await getLocaleUseCase.call(NoParams());

      if (locale == null) {
        // if locale is null, set the en locale
        locale = SupportLocale.en.locale;

        // set the locale
        await setLocaleUseCase.call(SetLocaleUseCaseParams(
          locale: locale,
        ));
      }

      emit(LocaleState(locale: locale));
    } catch (_) {
      rethrow;
    }
  }

  Future<bool> changeLocale({
    required SupportLocale supportLocale,
  }) async {
    try {
      // set the locale
      final result = await setLocaleUseCase.call(SetLocaleUseCaseParams(
        locale: supportLocale.locale,
      ));

      if (result) {
        // if success, emit the new locale
        emit(LocaleState(
          locale: supportLocale.locale,
        ));
      }

      return result;
    } catch (_) {
      rethrow;
    }
  }
}
