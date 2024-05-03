import 'package:flutter/material.dart';

import 'text_form_field_widget.dart';

class DateFormFieldWidget extends TextFormFieldWidget {
  const DateFormFieldWidget({
    super.key,
    super.title,
    super.hintText,
    super.controller,
    super.textAlign,
    super.validator,
    super.suffixIcon,
    super.initialValue,
    super.backgroundColor,
    super.onChanged,
    super.borderRadius,
    super.contentPadding,
    super.onTap,
    super.isDisabled,
  }) : super(
          readOnly: true,
          prefixIcon: const Icon(
            Icons.calendar_month,
            color: Colors.grey,
            size: 23,
          ),
        );
}
