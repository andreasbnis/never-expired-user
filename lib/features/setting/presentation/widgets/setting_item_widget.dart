import 'package:flutter/material.dart';

import '../../../../shared/configs/color_config.dart';
import '../../../../shared/configs/size_config.dart';
import '../../../../shared/configs/text_style_config.dart';

class SettingItemWidget extends StatelessWidget {
  final IconData? iconData;
  final String label;
  final Function() onTap;
  final bool? isHideArrowIcon;

  const SettingItemWidget({
    super.key,
    this.iconData,
    required this.label,
    required this.onTap,
    this.isHideArrowIcon,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 14,
          horizontal: SizeConfig.horizontalPadding,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (iconData != null) ...[
              Icon(
                iconData,
                size: 25,
              ),
              const SizedBox(
                width: 10,
              ),
            ],
            Expanded(
              child: Text(
                label,
                style: TextStyleConfig.description2,
              ),
            ),
            if (isHideArrowIcon != true) ...[
              const Icon(
                Icons.arrow_forward_ios,
                color: ColorConfig.textGrey3,
                size: 16,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
