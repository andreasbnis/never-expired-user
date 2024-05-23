import 'package:flutter/material.dart';

import '../../../../shared/configs/color_config.dart';
import '../../../../shared/configs/text_style_config.dart';
import '../../../../shared/extensions/context_parsing.dart';

class ProductItemDetailWidget extends StatelessWidget {
  final String title;
  final dynamic value;
  final Widget? valueWidget;

  const ProductItemDetailWidget({
    super.key,
    required this.title,
    this.value,
    this.valueWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 10,
      ),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: ColorConfig.divider,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyleConfig.description2,
          ),
          const SizedBox(
            width: 5,
          ),
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: context.width * 0.5,
            ),
            child: valueWidget ??
                Text(
                  "${value ?? "-"}",
                  style: TextStyleConfig.title7,
                  textAlign: TextAlign.end,
                ),
          ),
        ],
      ),
    );
  }
}
