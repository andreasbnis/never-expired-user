import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../shared/configs/color_config.dart';
import '../../../../../../shared/extensions/context_parsing.dart';
import '../../../../../../shared/extensions/validator_parsing.dart';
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
  @override
  void initState() {
    super.initState();

    _init();
  }

  void _init() {
    final productCategoryState =
        BlocProvider.of<ProductCategoryCubit>(context).state;
    if (productCategoryState is! ProductCategoryLoaded) {
      // if not loaded, get categories
      _onGetCategories();
    }
  }

  Future<void> _onGetCategories() async {
    BlocProvider.of<ProductCategoryCubit>(context).getCategories();
  }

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
            child: Form(
              key: state.secondStepFormKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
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
                        selectedValue: (state.categoryController.text.isEmpty)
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
        );
      },
    );
  }
}
