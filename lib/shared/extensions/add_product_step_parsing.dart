import 'package:flutter/material.dart';

import '../../features/product/presentation/pages/add_product/steps/first_step.dart';
import '../../features/product/presentation/pages/add_product/steps/last_step.dart';
import '../../features/product/presentation/pages/add_product/steps/second_step.dart';
import '../../features/product/presentation/pages/add_product/steps/third_step.dart';
import 'context_parsing.dart';

enum AddProductStep {
  first,
  second,
  third,
  last,
}

extension AddProductStateParsing on AddProductStep {
  String title(BuildContext context) {
    switch (this) {
      case AddProductStep.first:
        return context.locale.photos;
      case AddProductStep.second:
        return context.locale.details;
      case AddProductStep.third:
        return context.locale.quantityAndExpirationDate;
      case AddProductStep.last:
        return context.locale.reviewAndConfirmation;
    }
  }

  Widget get stepWidget {
    switch (this) {
      case AddProductStep.first:
        return const FirstStepWidget();
      case AddProductStep.second:
        return const SecondStepWidget();
      case AddProductStep.third:
        return const ThirdStepWidget();
      case AddProductStep.last:
        return const LastStepWidget();
    }
  }

  String confirmButtonText(
    BuildContext context,
  ) {
    switch (this) {
      case AddProductStep.first:
        return context.locale.next;
      case AddProductStep.second:
        return context.locale.next;
      case AddProductStep.third:
        return context.locale.next;
      case AddProductStep.last:
        return context.locale.submit;
    }
  }

  AddProductStep? nextStep() {
    if (index == AddProductStep.values.length - 1) {
      return null;
    }

    return AddProductStep.values[index + 1];
  }

  AddProductStep? previousStep() {
    if (index == 0) {
      return null;
    }

    return AddProductStep.values[index - 1];
  }
}
