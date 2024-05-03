import 'package:flutter/material.dart';

import '../configs/asset_path.dart';
import 'context_parsing.dart';

enum OnboardingItem {
  first,
  second,
  third,
}

extension OnboardingItemParsing on OnboardingItem {
  String title(BuildContext context) {
    switch (this) {
      case OnboardingItem.first:
        return context.locale.onboardingItemFirstTitle;
      case OnboardingItem.second:
        return context.locale.onboardingItemSecondTitle;
      case OnboardingItem.third:
        return context.locale.onboardingItemThirdTitle;
    }
  }

  String description(BuildContext context) {
    switch (this) {
      case OnboardingItem.first:
        return context.locale.onboardingItemFirstDescription;
      case OnboardingItem.second:
        return context.locale.onboardingItemSecondDescription;
      case OnboardingItem.third:
        return context.locale.onboardingItemThirdDescription;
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
