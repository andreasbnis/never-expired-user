import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/utils/image_compress_info.dart';
import '../../../../../../core/utils/toast_info.dart';
import '../../../../../../service_locator.dart';
import '../../../../../../shared/configs/color_config.dart';
import '../../../../../../shared/configs/text_style_config.dart';
import '../../../../../../shared/configs/toast_type_parsing.dart';
import '../../../../../../shared/extensions/context_parsing.dart';
import '../../../../../../shared/extensions/object_parsing.dart';
import '../../../../../../shared/extensions/product_photo_direction_parsing.dart';
import '../../../../../../shared/widgets/dialogs/select_image_dialog_widget.dart';
import '../../../cubit/add_product/add_product_cubit.dart';

class FirstStepWidget extends StatefulWidget {
  const FirstStepWidget({
    super.key,
  });

  @override
  State<FirstStepWidget> createState() => _FirstStepWidgetState();
}

class _FirstStepWidgetState extends State<FirstStepWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AddProductCubit, AddProductState>(
      builder: (context, state) {
        return SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(
                height: 20,
              ),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: ColorConfig.textGrey1,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SelectImageWidget(
                      title: ProductPhotoDirection.front.title(context),
                      selectedImage: state.frontImage,
                      onTap: () {
                        _onSelectImage(
                          direction: ProductPhotoDirection.front,
                        );
                      },
                    ),
                    SelectImageWidget(
                      title: ProductPhotoDirection.back.title(context),
                      selectedImage: state.backImage,
                      onTap: () {
                        _onSelectImage(
                          direction: ProductPhotoDirection.back,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _onSelectImage({
    required ProductPhotoDirection direction,
  }) async {
    try {
      File? result = await context.showDialog<File?>(
        child: const SelectImageDialogWidget(),
      );

      if (result == null) {
        return;
      }

      await sl<ImageCompressInfo>().compressImage(
        file: result,
      );

      switch (direction) {
        case ProductPhotoDirection.front:
          BlocProvider.of<AddProductCubit>(context).setFrontPhoto(
            photo: result,
          );
          break;
        case ProductPhotoDirection.back:
          BlocProvider.of<AddProductCubit>(context).setBackPhoto(
            photo: result,
          );
          break;
      }
    } catch (error) {
      sl<ToastInfo>().showToast(
        type: ToastType.error,
        message: error.message,
      );
    }
  }
}

class SelectImageWidget extends StatelessWidget {
  final String title;
  final File? selectedImage;
  final Function() onTap;

  const SelectImageWidget({
    super.key,
    required this.title,
    required this.selectedImage,
    required this.onTap,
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
