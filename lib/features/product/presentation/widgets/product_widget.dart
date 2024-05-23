import 'package:flutter/material.dart';

import '../../../../shared/configs/color_config.dart';
import '../../../../shared/configs/text_style_config.dart';
import '../../../../shared/widgets/images/network_image_widget.dart';

class ProductWidget extends StatelessWidget {
  const ProductWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 10,
      ),
      color: Colors.white,
      child: Row(
        children: [
          NetworkImageWidget(
            size: const Size(70, 80),
            fit: BoxFit.cover,
            borderRadius: BorderRadius.circular(8),
          ),
          const SizedBox(
            width: 10,
          ),
          Expanded(
            child: SizedBox(
              height: 70,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "This is product title This is product title",
                    style: TextStyleConfig.title3.copyWith(
                      color: ColorConfig.black2,
                    ),
                  ),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: "Expired date: ",
                          style: TextStyleConfig.description4.copyWith(
                            color: ColorConfig.black2,
                          ),
                        ),
                        TextSpan(
                          text: "10-10-2024",
                          style: TextStyleConfig.title2.copyWith(
                            color: ColorConfig.black2,
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
