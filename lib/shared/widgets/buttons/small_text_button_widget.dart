import 'package:flutter/material.dart';

import '../../configs/text_style_config.dart';
import 'button_widget.dart';

class SmallTextButtonWidget extends ButtonWidget {
  SmallTextButtonWidget({
    super.key,
    super.child,
    super.onTap,
    super.textColor,
    super.borderColor,
    super.backgroundColor,
    super.borderRadius,
    super.elevation,
    super.isLoading,
    super.isDisabled,
    super.text,
    super.width,
  }) : super(
          height: 40,
          style: TextStyleConfig.title6.copyWith(
            color: textColor ?? Colors.white,
          ),
        );
}
