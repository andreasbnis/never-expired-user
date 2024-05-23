import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

import '../../../../shared/configs/color_config.dart';
import '../../../../shared/configs/text_style_config.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/widgets/images/network_image_widget.dart';

class SelectImageWidget extends StatelessWidget {
  final String title;
  final File? selectedImage;
  final String? selectedImageNetworkUrl;
  final Function()? onTap;

  const SelectImageWidget({
    super.key,
    required this.title,
    required this.selectedImage,
    this.selectedImageNetworkUrl,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyleConfig.title3,
          ),
          const SizedBox(
            height: 10,
          ),
          if (selectedImage != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: Image.file(
                selectedImage!,
                height: context.width * 0.355,
                width: context.width * 0.355,
                fit: BoxFit.contain,
              ),
            ),
          ] else if (selectedImageNetworkUrl != null &&
              selectedImageNetworkUrl!.isNotEmpty) ...[
            NetworkImageWidget(
              imageUrl: selectedImageNetworkUrl,
              size: Size(context.width * 0.355, context.width * 0.355),
              fit: BoxFit.cover,
              borderRadius: BorderRadius.circular(5),
            ),
          ] else ...[
            DottedBorder(
              radius: const Radius.circular(5),
              color: ColorConfig.textGrey1,
              borderType: BorderType.RRect,
              child: SizedBox(
                height: context.width * 0.355,
                width: context.width * 0.355,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.add_photo_alternate_outlined,
                      size: 40,
                      color: ColorConfig.textGrey3,
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Text(
                      context.locale.addNewPhoto,
                      style: const TextStyle(
                        fontSize: 12,
                        color: ColorConfig.textGrey3,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
