import 'package:flutter/material.dart';

import '../../../../shared/configs/asset_path.dart';
import '../../../../shared/configs/color_config.dart';
import '../../../../shared/configs/text_style_config.dart';
import '../../../../shared/extensions/bottom_navigation_item_parsing.dart';
import '../../../../shared/extensions/context_parsing.dart';

class BottomNavigationItemWidget extends StatelessWidget {
  final BottomNavigationItem item;
  final bool isActive;
  final Function(BottomNavigationItem selectedItem) onTap;

  const BottomNavigationItemWidget({
    super.key,
    required this.item,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onTap(item),
      child: SizedBox(
        width: context.width / BottomNavigationItem.values.length,
        height: 65,
        child: (item == BottomNavigationItem.scan)
            ? const FloatingScanItemWidget()
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    item.iconData,
                    color: _color,
                  ),
                  Text(
                    item.label,
                    style: TextStyleConfig.description3.copyWith(
                      fontWeight: _fontWeight,
                      color: _color,
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Color get _color {
    if (isActive) {
      return ColorConfig.main;
    } else {
      return ColorConfig.textGrey2;
    }
  }

  FontWeight get _fontWeight {
    if (isActive) {
      return FontWeight.w600;
    } else {
      return FontWeight.w400;
    }
  }
}

class FloatingScanItemWidget extends StatelessWidget {
  const FloatingScanItemWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        Positioned(
          bottom: 30,
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: ColorConfig.main,
            ),
            child: Image.asset(
              AssetPath.barcodeScannerIcon,
              color: ColorConfig.primary,
              height: 25,
            ),
          ),
        ),
        Positioned(
          bottom: 12,
          child: Text(
            "Scan",
            style: TextStyleConfig.description3.copyWith(
              fontWeight: FontWeight.w500,
              color: ColorConfig.main,
            ),
          ),
        ),
      ],
    );
  }
}
