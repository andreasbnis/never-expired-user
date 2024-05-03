import 'package:flutter/material.dart';

import '../../configs/text_style_config.dart';
import 'button_widget.dart';

class NormalTextButtonWidget extends ButtonWidget {
  NormalTextButtonWidget({
    super.key,
    super.child,
    super.onTap,
    super.textColor,
    super.borderColor,
    super.backgroundColor,
    final BorderRadiusGeometry? borderRadius,
    super.elevation,
    super.isLoading,
    super.isDisabled,
    super.text,
    super.width,
  }) : super(
          height: 50,
          style: TextStyleConfig.title2.copyWith(
            color: textColor ?? Colors.white,
          ),
        );
}
