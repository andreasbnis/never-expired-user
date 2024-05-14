import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

import '../../configs/color_config.dart';
import '../../configs/text_style_config.dart';

class DropdownWidget<T> extends StatelessWidget {
  final String? title, hintText;
  final List<DropdownMenuItem<T>>? items;
  final Function(T? value) onChanged;
  final String? Function(dynamic value)? validate;
  final T? selectedValue;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? contentPadding;
  final List<Widget> selectedItemBuilder;
  final bool? isDisabled, isLoading;
  final Color? backgroundColor;

  const DropdownWidget({
    super.key,
    this.title,
    this.hintText,
    required this.items,
    required this.onChanged,
    required this.selectedValue,
    this.validate,
    this.borderRadius,
    this.contentPadding,
    required this.selectedItemBuilder,
    this.isDisabled,
    this.isLoading,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null) ...[
          Text(
            title!,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(
            height: 5,
          ),
        ],
        Stack(
          children: [
            DropdownButtonFormField2(
              value: selectedValue,
              hint: (hintText == null)
                  ? null
                  : Text(
                      hintText!,
                      style: TextStyleConfig.description4.copyWith(
                        color: ColorConfig.textGrey1,
                      ),
                    ),
              style: textStyle,
              items: items,
              onChanged: onChanged,
              validator: validate,
              selectedItemBuilder: (context) {
                return selectedItemBuilder;
              },
              menuItemStyleData: const MenuItemStyleData(
                padding: EdgeInsets.zero,
              ),
              decoration: InputDecoration(
                contentPadding: contentPadding ??
                    const EdgeInsets.only(
                      top: 15,
                      bottom: 15,
                      right: 16,
                      left: 16,
                    ),
                isDense: true,
                filled: true,
                fillColor: fillColor ?? Colors.white,
                border: _buildOutlineInputBorder(
                  borderColor: ColorConfig.textGrey1,
                ),
                enabledBorder: _buildOutlineInputBorder(
                  borderColor: ColorConfig.textGrey1,
                ),
                focusedBorder: _buildOutlineInputBorder(
                  borderColor: Colors.black,
                ),
                errorBorder: _buildOutlineInputBorder(
                  borderColor: Colors.red,
                ),
                focusedErrorBorder: _buildOutlineInputBorder(
                  borderColor: Colors.red,
                ),
              ),
            ),
            if (isLoading == true) ...[
              Positioned.fill(
                child: Container(
                  color: Colors.transparent,
                  child: const Center(
                    child: SizedBox(
                      height: 23,
                      width: 23,
                      child: CircularProgressIndicator(
                        color: Colors.black,
                        strokeWidth: 2,
                      ),
                    ),
                  ),
                ),
              ),
            ],
            if (isDisabled == true) ...[
              Positioned.fill(
                child: Container(
                  color: Colors.transparent,
                ),
              ),
            ]
          ],
        ),
      ],
    );
  }

  Color? get fillColor {
    if (backgroundColor != null) {
      return backgroundColor;
    }

    if (isDisabled == true || isLoading == true) {
      return ColorConfig.disable;
    }

    return null;
  }

  TextStyle get textStyle {
    TextStyle defaultTextStyle = TextStyleConfig.description4.copyWith(
      color: Colors.black,
    );

    if (isDisabled == true || isLoading == true) {
      defaultTextStyle = defaultTextStyle.copyWith(
        color: ColorConfig.textGrey1,
      );
    }

    return defaultTextStyle;
  }

  OutlineInputBorder _buildOutlineInputBorder({
    required Color borderColor,
  }) {
    return OutlineInputBorder(
      borderRadius: borderRadius ?? BorderRadius.circular(8),
      borderSide: BorderSide(
        color: borderColor,
      ),
    );
  }
}
