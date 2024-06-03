import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/utils/toast_info.dart';
import '../../../../../../service_locator.dart';
import '../../../../../../shared/configs/color_config.dart';
import '../../../../../../shared/configs/toast_type_parsing.dart';
import '../../../../../../shared/extensions/add_product_type_parsing.dart';
import '../../../../../../shared/extensions/context_parsing.dart';
import '../../../../../../shared/extensions/object_parsing.dart';
import '../../../../../../shared/extensions/product_photo_direction_parsing.dart';
import '../../../../../../shared/widgets/dialogs/select_image_dialog_widget.dart';
import '../../../cubit/add_product/add_product_cubit.dart';
import '../../../widgets/select_image_widget.dart';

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
          child: Container(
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
                  selectedImageNetworkUrl: state.networkFrontImageUrl,
                  onTap: () {
                    if (state.type != AddProductType.submitNew) {
                      return;
                    }

                    _onSelectImage(
                      direction: ProductPhotoDirection.front,
                    );
                  },
                ),
                SelectImageWidget(
                  title: ProductPhotoDirection.back.title(context),
                  selectedImage: state.backImage,
                  selectedImageNetworkUrl: state.networkBackImageUrl,
                  onTap: () {
                    if (state.type != AddProductType.submitNew) {
                      return;
                    }

                    _onSelectImage(
                      direction: ProductPhotoDirection.back,
                    );
                  },
                ),
              ],
            ),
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
