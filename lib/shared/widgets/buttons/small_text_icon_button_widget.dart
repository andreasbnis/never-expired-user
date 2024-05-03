import 'package:flutter/material.dart';

import '../../configs/text_style_config.dart';
import 'button_widget.dart';

class SmallTextIconButtonWidget extends ButtonWidget {
  final String title;
  final IconData iconData;

  SmallTextIconButtonWidget({
    super.key,
    super.onTap,
    super.textColor,
    super.borderColor,
    super.backgroundColor,
    super.elevation,
    super.isLoading,
    super.isDisabled,
    super.width,
    super.borderRadius,
    super.padding,
    required this.title,
    required this.iconData,
  }) : super(
          height: 40,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: TextStyleConfig.title6.copyWith(
                  color: textColor ?? Colors.white,
                ),
              ),
              const Spacer(),
              Icon(
                iconData,
                color: textColor ?? Colors.white,
              ),
            ],
          ),
        );
}
