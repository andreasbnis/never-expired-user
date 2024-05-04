import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../configs/color_config.dart';
import '../../configs/text_style_config.dart';
import '../../extensions/context_parsing.dart';

class TextFormFieldWidget extends StatefulWidget {
  final String? title;
  final String? hintText;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final TextAlign? textAlign;
  final String? Function(String?)? validator;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool? readOnly;
  final String? initialValue;
  final Color? backgroundColor;
  final FocusNode? focusNode;
  final Function(String)? onChanged;
  final List<TextInputFormatter>? inputFormatters;
  final int maxLines;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? contentPadding;
  final Function()? onTap;
  final Function()? onEditingComplete;
  final bool? isDisabled;
  final Function()? onClear;

  const TextFormFieldWidget({
    super.key,
    this.title,
    this.hintText,
    this.controller,
    this.keyboardType,
    this.textAlign,
    this.validator,
    this.prefixIcon,
    this.suffixIcon,
    this.readOnly,
    this.initialValue,
    this.backgroundColor,
    this.focusNode,
    this.onChanged,
    this.inputFormatters,
    this.maxLines = 1,
    this.borderRadius,
    this.contentPadding,
    this.onTap,
    this.onEditingComplete,
    this.isDisabled,
    this.onClear,
  });

  @override
  State<TextFormFieldWidget> createState() => _TextFormFieldWidgetState();
}

class _TextFormFieldWidgetState extends State<TextFormFieldWidget> {
  bool _obscureText = false;

  @override
  void initState() {
    _obscureText = widget.keyboardType == TextInputType.visiblePassword;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title != null) ...[
          Text(
            widget.title!,
            style: TextStyleConfig.title3,
          ),
          const SizedBox(
            height: 5,
          ),
        ],
        TextFormField(
          controller: widget.controller,
          initialValue: widget.initialValue,
          textAlign: widget.textAlign ?? TextAlign.start,
          keyboardType: widget.keyboardType,
          readOnly: widget.readOnly ?? false,
          focusNode: widget.focusNode,
          onChanged: _onChange,
          maxLines: widget.maxLines,
          inputFormatters: widget.inputFormatters,
          onTap: widget.onTap,
          onEditingComplete: widget.onEditingComplete,
          obscureText: _obscureText,
          style: textStyle,
          decoration: InputDecoration(
            hintText: widget.hintText,
            fillColor: fillColor ?? Colors.white,
            filled: true,
            prefixIcon: widget.prefixIcon,
            suffixIcon: _buildSuffixIcon(),
            hintStyle: TextStyleConfig.description4.copyWith(
              color: ColorConfig.textGrey1,
            ),
            border: _buildOutlineInputBorder(
              borderColor: ColorConfig.textGrey1,
            ),
            enabledBorder: _buildOutlineInputBorder(
              borderColor: ColorConfig.textGrey1,
            ),
            focusedBorder: _buildOutlineInputBorder(
              borderColor: Colors.black,
            ),
            contentPadding: widget.contentPadding ??
                const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
            errorBorder: _buildOutlineInputBorder(
              borderColor: Colors.red,
            ),
            focusedErrorBorder: _buildOutlineInputBorder(
              borderColor: Colors.red,
            ),
          ),
          validator: widget.validator,
        ),
      ],
    );
  }

  Color? get fillColor {
    if (widget.backgroundColor != null) {
      return widget.backgroundColor;
    }

    if (widget.isDisabled == true) {
      return ColorConfig.disable;
    }

    return null;
  }

  TextStyle get textStyle {
    TextStyle defaultTextStyle = TextStyleConfig.description4.copyWith(
      color: Colors.black,
    );

    if (widget.isDisabled == true) {
      defaultTextStyle = defaultTextStyle.copyWith(
        color: ColorConfig.textGrey1,
      );
    }

    return defaultTextStyle;
  }

  Widget? _buildSuffixIcon() {
    if (widget.suffixIcon != null) {
      return widget.suffixIcon!;
    }

    if (widget.keyboardType == TextInputType.visiblePassword) {
      return GestureDetector(
        onTap: () {
          setState(() {
            _obscureText = !_obscureText;
          });
        },
        child: Icon(
          _obscureText ? Icons.visibility : Icons.visibility_off,
          color: ColorConfig.textGrey1,
        ),
      );
    }

    if (widget.onClear != null && widget.controller?.text.isNotEmpty == true) {
      return GestureDetector(
        onTap: () {
          // close keyboard
          context.closeKeyboard;

          // clear text
          widget.controller?.clear();

          // reload
          setState(() {});

          // callback
          widget.onClear!();
        },
        child: const Icon(
          Icons.close,
          color: ColorConfig.textGrey1,
        ),
      );
    }

    return null;
  }

  OutlineInputBorder _buildOutlineInputBorder({
    required Color borderColor,
  }) {
    return OutlineInputBorder(
      borderRadius: widget.borderRadius ?? BorderRadius.circular(8),
      borderSide: BorderSide(
        color: borderColor,
      ),
    );
  }

  void _onChange(String value) {
    if (widget.onChanged != null) {
      widget.onChanged!(value);
    }

    // reload
    setState(() {});
  }
}
