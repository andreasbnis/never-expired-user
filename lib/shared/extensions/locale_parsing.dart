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

  String get language {
    switch (this) {
      case SupportLocale.en:
        return 'English';
      case SupportLocale.id:
        return 'Indonesia';
    }
  }
}
