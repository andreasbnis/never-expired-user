import 'package:expiring_products_user/shared/configs/asset_path.dart';

enum OnboardingItem {
  first,
  second,
  third,
}

extension OnboardingItemParsing on OnboardingItem {
  String get title {
    switch (this) {
      case OnboardingItem.first:
        return 'Note the expiration date of your products';
      case OnboardingItem.second:
        return 'Group your products easily';
      case OnboardingItem.third:
        return 'Get expired notifications';
    }
  }

  String get description {
    switch (this) {
      case OnboardingItem.first:
        return 'You can note the expiration date of your products and get notifications when they expire.';
      case OnboardingItem.second:
        return 'You can group your products by category and easily access them.';
      case OnboardingItem.third:
        return 'You can get notifications when your products expire.';
    }
  }

  String get imageSvgPath {
    switch (this) {
      case OnboardingItem.first:
        return AssetPath.notesListIllustration;
      case OnboardingItem.second:
        return AssetPath.myFilesIllustration;
      case OnboardingItem.third:
        return AssetPath.pushNotificationsIllustration;
    }
  }
}
