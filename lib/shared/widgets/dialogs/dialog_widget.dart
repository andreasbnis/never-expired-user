import 'package:auto_size_text/auto_size_text.dart';
import '../../configs/color_config.dart';
import '../../configs/text_style_config.dart';
import 'package:flutter/material.dart';

import '../../extensions/context_parsing.dart';

class DialogWidget extends StatelessWidget {
  final String title;
  final String description;
  final Widget imageWidget;
  final Widget buttonWidget;

  const DialogWidget({
    super.key,
    required this.title,
    required this.description,
    required this.imageWidget,
    required this.buttonWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 285,
      padding: const EdgeInsets.only(
        left: 22,
        top: 22,
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 239,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AutoSizeText(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyleConfig.title4,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    AutoSizeText(
                      description,
                      maxLines: 10,
                      style: TextStyleConfig.description4.copyWith(
                        color: ColorConfig.black3,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: SafeArea(
                        top: false,
                        left: false,
                        right: false,
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 15),
                          child: buttonWidget,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: context.width * 0.45,
                    ),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: imageWidget,
          ),
        ],
      ),
    );
  }
}
