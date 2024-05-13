import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/utils/local_picker_info.dart';
import '../../../service_locator.dart';
import '../../configs/color_config.dart';
import '../../configs/size_config.dart';
import '../../configs/text_style_config.dart';
import '../../extensions/context_parsing.dart';
import '../app_bars/app_bar_widget.dart';
import '../buttons/normal_text_button_widget.dart';

class SelectImageDialogWidget extends StatelessWidget {
  const SelectImageDialogWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        AppBarWidget.bottomSheet(
          title: context.locale.selectPhotoFrom,
          context: context,
        ),
        const SizedBox(
          height: 26,
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.horizontalPadding,
          ),
          child: Column(
            children: [
              NormalTextButtonWidget(
                width: context.width,
                backgroundColor: Colors.white,
                borderColor: ColorConfig.main,
                onTap: () => _onSelectImage(
                  source: ImageSource.camera,
                  context: context,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.camera_alt_outlined,
                      size: 20,
                      color: ColorConfig.main,
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Text(
                      context.locale.camera.toUpperCase(),
                      style: TextStyleConfig.title2.copyWith(
                        color: ColorConfig.main,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              NormalTextButtonWidget(
                width: context.width,
                onTap: () => _onSelectImage(
                  source: ImageSource.gallery,
                  context: context,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.image,
                      size: 20,
                      color: Colors.white,
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Text(
                      context.locale.gallery.toUpperCase(),
                      style: TextStyleConfig.title2.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: SizeConfig.bottomPadding,
        ),
      ],
    );
  }

  Future<void> _onSelectImage({
    required ImageSource source,
    required BuildContext context,
  }) async {
    try {
      final result = await sl<LocalPickerInfo>().selectImage(
        imageSource: source,
      );

      if (result == null) {
        return;
      }

      Navigator.pop(context, result);
    } catch (_) {
      rethrow;
    }
  }
}
