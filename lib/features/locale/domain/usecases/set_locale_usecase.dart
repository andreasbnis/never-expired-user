import 'dart:ui';

import '../../../../core/usecases/usecase.dart';
import '../repositories/locale_repository.dart';

class SetLocaleUseCase extends UseCase<bool, SetLocaleUseCaseParams> {
  final LocaleRepository localeRepository;

  SetLocaleUseCase({
    required this.localeRepository,
  });

  @override
  Future<bool> call(SetLocaleUseCaseParams params) async {
    return await localeRepository.setLocale(
      locale: params.locale,
    );
  }
}

class SetLocaleUseCaseParams {
  final Locale locale;

  SetLocaleUseCaseParams({
    required this.locale,
  });
}
