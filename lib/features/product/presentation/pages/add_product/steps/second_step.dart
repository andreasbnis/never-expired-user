import 'dart:io';

import 'package:collection/collection.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/utils/toast_info.dart';
import '../../../../../../service_locator.dart';
import '../../../../../../shared/configs/color_config.dart';
import '../../../../../../shared/configs/text_style_config.dart';
import '../../../../../../shared/configs/toast_type_parsing.dart';
import '../../../../../../shared/extensions/context_parsing.dart';
import '../../../../../../shared/extensions/object_parsing.dart';
import '../../../../../../shared/extensions/product_photo_direction_parsing.dart';
import '../../../../../../shared/extensions/validator_parsing.dart';
import '../../../../../../shared/widgets/dialogs/select_image_dialog_widget.dart';
import '../../../../../../shared/widgets/dropdowns/string_dropdown_widget.dart';
import '../../../../../../shared/widgets/forms/text_form_field_widget.dart';
import '../../../../data/models/category_model.dart';
import '../../../cubit/add_product/add_product_cubit.dart';
import '../../../cubit/product_category/product_category_cubit.dart';

class SecondStepWidget extends StatefulWidget {
  const SecondStepWidget({
    super.key,
  });

  @override
  State<SecondStepWidget> createState() => _SecondStepWidgetState();
}

class _SecondStepWidgetState extends State<SecondStepWidget> {
  final _formKey = GlobalKey<FormState>();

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
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormFieldWidget(
                        controller: state.barcodeController,
                        title: context.locale.barcodeNumber,
                        hintText: context.locale.inputBarcodeNumber,
                        readOnly: true,
                        validator: (val) {
                          return state.barcodeController.cannotEmpty(
                            context: context,
                          );
                        },
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      BlocBuilder<ProductCategoryCubit, ProductCategoryState>(
                        builder: (context, categoryState) {
                          List<CategoryModel> categories = [];
                          if (categoryState is ProductCategoryLoaded) {
                            categories = categoryState.categories;
                          }

                          return StringDropdownWidget(
                            title: context.locale.category,
                            hintText: context.locale.selectCategory,
                            isLoading: categoryState is ProductCategoryLoading,
                            options: categories.map((category) {
                              return category.category ?? "";
                            }).toList(),
                            selectedValue:
                                (state.categoryController.text.isEmpty)
                                    ? null
                                    : state.categoryController.text,
                            onChanged: (option) {
                              if (option == null) {
                                return;
                              }

                              // set category
                              final category = categories.firstWhereOrNull(
                                (element) => element.category == option,
                              );
                              if (category != null) {
                                BlocProvider.of<AddProductCubit>(context)
                                    .setCategory(
                                  category: category,
                                );
                              }
                            },
                            validator: (val) {
                              return state.categoryController.cannotEmpty(
                                context: context,
                              );
                            },
                          );
                        },
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      TextFormFieldWidget(
                        controller: state.productNameController,
                        title: context.locale.title,
                        hintText: context.locale.inputTitle,
                        validator: (val) {
                          return state.productNameController.cannotEmpty(
                            context: context,
                          );
                        },
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      TextFormFieldWidget(
                        controller: state.productDescriptionController,
                        title:
                            "${context.locale.description} (${context.locale.optional.toLowerCase()})",
                        hintText: context.locale.inputDescription,
                        maxLines: 3,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            child: TextFormFieldWidget(
                              controller: state.weightPerItemController,
                              title:
                                  "${context.locale.weightPerItem} (${context.locale.optional.toLowerCase()})",
                              hintText: context.locale.inputWeight,
                              keyboardType: TextInputType.number,
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Expanded(
                            child: TextFormFieldWidget(
                              controller: state.weightUnitController,
                              title:
                                  "${context.locale.weightUnit} (${context.locale.optional.toLowerCase()})",
                              hintText: context.locale.inputWeightUnit,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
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
