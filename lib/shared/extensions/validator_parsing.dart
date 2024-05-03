import 'package:flutter/material.dart';

import 'context_parsing.dart';
import 'string_parsing.dart';

extension TextEditingControllerParsing on TextEditingController {
  String? cannotEmpty({
    required BuildContext context,
  }) {
    if (text.isEmpty) {
      return context.locale.cannotBeEmpty;
    }

    return null;
  }

  String? validateEmail({
    required BuildContext context,
  }) {
    if (text.isEmpty) {
      return context.locale.cannotBeEmpty;
    }

    if (!text.isEmail) {
      return context.locale.invalidEmail;
    }

    return null;
  }

  String? validatePassword({
    required BuildContext context,
  }) {
    if (text.isEmpty) {
      return context.locale.cannotBeEmpty;
    }

    if (text.length < 6) {
      return context.locale.passwordsMustBe6Characters;
    }

    if (!text.isContainsLetter) {
      return 'Password must contain at least 1 letter';
    }

    if (!text.isContainsNumber) {
      return 'Password must contain at least 1 number';
    }

    return null;
  }

  String? validateConfirmPassword({
    required BuildContext context,
    required String anotherPassword,
  }) {
    if (text.isEmpty) {
      return context.locale.cannotBeEmpty;
    }

    if (text != anotherPassword) {
      return context.locale.passwordsDoNotMatch;
    }

    return null;
  }
}
