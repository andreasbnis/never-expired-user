import 'dart:ui';

enum SupportLocale {
  en,
  id,
}

extension SupportLocaleExtension on SupportLocale {
  Locale get locale {
    switch (this) {
      case SupportLocale.en:
        return const Locale('en');
      case SupportLocale.id:
        return const Locale('id');
    }
  }
}
