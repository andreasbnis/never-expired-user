import 'package:flutter/material.dart';

import '../../../core/utils/debouncer_info.dart';
import 'text_form_field_widget.dart';

class SearchFormFieldWidget extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final Function()? onClear;
  final Function(String? query)? onChanged;
  final bool? isDisableDebouncer;
  final EdgeInsetsGeometry? contentPadding;
  final bool? autoFocus;
  final BorderRadius? borderRadius;

  const SearchFormFieldWidget({
    super.key,
    this.controller,
    this.hintText,
    this.onClear,
    this.onChanged,
    this.isDisableDebouncer,
    this.contentPadding,
    this.autoFocus,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormFieldWidget(
      controller: controller,
      hintText: hintText,
      onClear: onClear,
      contentPadding: contentPadding,
      autoFocus: autoFocus,
      borderRadius: borderRadius,
      onChanged: (value) {
        if (onChanged == null) {
          return;
        }

        if (isDisableDebouncer == true) {
          onChanged!(value);

          return;
        }

        // debounce for 0.8 seconds
        final debouncer = DebouncerInfo(milliseconds: 800);

        debouncer.run(() {
          if (value == controller?.text) {
            // do handle change when bouncer value same with text controller
            onChanged!(value);
          }
        });
      },
    );
  }
}
