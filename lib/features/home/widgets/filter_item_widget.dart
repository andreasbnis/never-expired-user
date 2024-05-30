import 'package:flutter/material.dart';

import '../../../shared/configs/color_config.dart';
import '../../../shared/configs/text_style_config.dart';

class FilterItemWidget extends StatelessWidget {
  final String title;
  final bool isSelected;
  final Function()? onTap;

  const FilterItemWidget({
    super.key,
    required this.title,
    required this.isSelected,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 10,
          horizontal: 16,
        ),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? ColorConfig.primary : ColorConfig.textGrey1,
          ),
          borderRadius: BorderRadius.circular(4),
          color: isSelected
              ? ColorConfig.primary.withOpacity(0.2)
              : Colors.transparent,
        ),
        child: Text(
          title,
          style: TextStyleConfig.description5.copyWith(
            color: ColorConfig.black3,
          ),
        ),
      ),
    );
  }
}
