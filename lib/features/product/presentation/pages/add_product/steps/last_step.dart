import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../shared/configs/color_config.dart';
import '../../../../../../shared/extensions/context_parsing.dart';
import '../../../../../../shared/extensions/date_time_parsing.dart';
import '../../../../../../shared/extensions/product_photo_direction_parsing.dart';
import '../../../../../../shared/widgets/dropdowns/string_dropdown_widget.dart';
import '../../../../../../shared/widgets/forms/date_form_field_widget.dart';
import '../../../../../../shared/widgets/forms/text_form_field_widget.dart';
import '../../../../data/models/category_model.dart';
import '../../../../data/models/location_model.dart';
import '../../../cubit/add_product/add_product_cubit.dart';
import '../../../cubit/product_category/product_category_cubit.dart';
import '../../../cubit/product_locations/product_locations_cubit.dart';
import '../../../widgets/select_image_widget.dart';

class LastStepWidget extends StatefulWidget {
  const LastStepWidget({
    super.key,
  });

  @override
  State<LastStepWidget> createState() => _LastStepWidgetState();
}

class _LastStepWidgetState extends State<LastStepWidget> {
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
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SelectImageWidget(
                      title: ProductPhotoDirection.front.title(context),
                      selectedImage: state.frontImage,
                      selectedImageNetworkUrl: state.networkFrontImageUrl,
                    ),
                    SelectImageWidget(
                      title: ProductPhotoDirection.back.title(context),
                      selectedImage: state.backImage,
                      selectedImageNetworkUrl: state.networkBackImageUrl,
                    ),
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                TextFormFieldWidget(
                  initialValue: state.barcode,
                  title: context.locale.barcodeNumber,
                  hintText: context.locale.inputBarcodeNumber,
                  readOnly: true,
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
                      isDisabled: true,
                      options: categories.map((category) {
                        return category.category ?? "";
                      }).toList(),
                      selectedValue: state.category?.category,
                    );
                  },
                ),
                const SizedBox(
                  height: 10,
                ),
                TextFormFieldWidget(
                  initialValue: state.productName,
                  title: context.locale.title,
                  hintText: context.locale.inputTitle,
                  readOnly: true,
                ),
                const SizedBox(
                  height: 10,
                ),
                TextFormFieldWidget(
                  initialValue: state.productDescription,
                  title:
                      "${context.locale.description} (${context.locale.optional.toLowerCase()})",
                  hintText: context.locale.inputDescription,
                  maxLines: 3,
                  readOnly: true,
                ),
                const SizedBox(
                  height: 10,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: TextFormFieldWidget(
                        initialValue: state.weightPerUnit,
                        title:
                            "${context.locale.weightPerItem} (${context.locale.optional.toLowerCase()})",
                        hintText: context.locale.inputWeight,
                        keyboardType: TextInputType.number,
                        readOnly: true,
                      ),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: TextFormFieldWidget(
                        initialValue: state.weightUnit,
                        title:
                            "${context.locale.weightUnit} (${context.locale.optional.toLowerCase()})",
                        hintText: context.locale.inputWeightUnit,
                        readOnly: true,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                TextFormFieldWidget(
                  initialValue: state.quantity,
                  title: context.locale.quantity,
                  hintText: context.locale.inputQuantity,
                  keyboardType: TextInputType.number,
                  readOnly: true,
                ),
                const SizedBox(
                  height: 10,
                ),
                DateFormFieldWidget(
                  initialValue: state.expiryDate!.toDateApi,
                  title: context.locale.expirationDate,
                  hintText: context.locale.inputWeightUnit,
                ),
                const SizedBox(
                  height: 10,
                ),
                BlocBuilder<ProductLocationsCubit, ProductLocationsState>(
                  builder: (context, locationsState) {
                    List<LocationModel> locations = [];
                    if (locationsState is ProductLocationsLoaded) {
                      locations = locationsState.locations;
                    }

                    return StringDropdownWidget(
                      title: context.locale.location,
                      hintText: context.locale.selectLocation,
                      isLoading: locationsState is ProductLocationsLoading,
                      isDisabled: true,
                      options: locations.map((location) {
                        return location.location ?? "";
                      }).toList(),
                      selectedValue: state.location?.location,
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
}
