import 'package:flutter/material.dart';

import '../../configs/color_config.dart';

class ButtonWidget extends StatelessWidget {
  final Color? textColor, borderColor, backgroundColor;
  final Function()? onTap;
  final Widget? child;
  final double? elevation;
  final bool? isLoading, isDisabled;
  final String? text;
  final double? height, width;
  final BorderRadiusGeometry? borderRadius;
  final EdgeInsetsGeometry? padding;
  final TextStyle? style;

  const ButtonWidget({
    super.key,
    this.child,
    this.onTap,
    this.textColor,
    this.borderColor,
    this.backgroundColor,
    this.elevation,
    this.isLoading,
    this.isDisabled,
    this.text,
    this.height,
    this.width,
    this.borderRadius,
    this.padding,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: ElevatedButton(
        onPressed: () {
          if (isDisabled == true) {
            return;
          }

          if (onTap == null) {
            return;
          }

          if (isLoading == true) {
            return;
          }

          onTap!();
        },
        style: ButtonStyle(
          shape: MaterialStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: borderRadius ?? BorderRadius.circular(8),
              side: BorderSide(
                color: borderColor ?? backgroundColor ?? Colors.transparent,
              ),
            ),
          ),
          padding: MaterialStateProperty.all(padding),
          elevation: MaterialStateProperty.all(elevation ?? 0),
          backgroundColor: MaterialStateProperty.all(
            buttonBackgroundColor,
          ),
        ),
        child: buttonChild,
      ),
    );
  }

  Widget? get buttonChild {
    if (isLoading == true) {
      return SizedBox(
        height: 23,
        width: 23,
        child: CircularProgressIndicator(
          color: textColor ?? Colors.white,
          strokeWidth: 2,
        ),
      );
    }

    if (text != null) {
      return Text(
        text!,
        style: style ??
            TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: textColor ?? Colors.white,
            ),
      );
    }

    return child;
  }

  Color get buttonBackgroundColor {
    if (isDisabled == true) {
      return ColorConfig.disable;
    }

    if (backgroundColor != null) {
      return backgroundColor!;
    }

    return ColorConfig.main;
  }
}
