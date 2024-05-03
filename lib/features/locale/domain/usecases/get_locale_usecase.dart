import 'dart:ui';

import '../../../../core/usecases/usecase.dart';
import '../repositories/locale_repository.dart';

class GetLocaleUseCase extends UseCase<Locale?, NoParams> {
  final LocaleRepository localeRepository;

  GetLocaleUseCase({
    required this.localeRepository,
  });

  @override
  Future<Locale?> call(NoParams params) async {
    return await localeRepository.getLocale();
  }
}
