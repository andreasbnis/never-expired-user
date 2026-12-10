import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../shared/configs/color_config.dart';
import '../../../../../../shared/extensions/add_product_type_parsing.dart';
import '../../../../../../shared/extensions/context_parsing.dart';
import '../../../../../../shared/extensions/validator_parsing.dart';
import '../../../../../../shared/widgets/dropdowns/string_dropdown_widget.dart';
import '../../../../../../shared/widgets/forms/text_form_field_widget.dart';
import '../../../../../../core/space/space_service.dart';
import '../../../../../../service_locator.dart';
import '../../../../data/models/category_model.dart';
import '../../../../domain/umkm_permit.dart';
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
  final barcodeController = TextEditingController();
  final productNameController = TextEditingController();
  final productDescriptionController = TextEditingController();
  final weightPerUnitController = TextEditingController();
  final weightUnitController = TextEditingController();
  final permitNumberController = TextEditingController();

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

    // text controller
    final addProductState = BlocProvider.of<AddProductCubit>(context).state;
    barcodeController.text = addProductState.barcode;
    productNameController.text = addProductState.productName;
    productDescriptionController.text = addProductState.productDescription;
    weightPerUnitController.text = addProductState.weightPerUnit;
    weightUnitController.text = addProductState.weightUnit;
    permitNumberController.text = addProductState.permitNumber;
  }

  Future<void> _onGetCategories() async {
    BlocProvider.of<ProductCategoryCubit>(context).getCategories();
  }

  @override
  void dispose() {
    super.dispose();

    barcodeController.dispose();
    productNameController.dispose();
    productDescriptionController.dispose();
    weightPerUnitController.dispose();
    weightUnitController.dispose();
    permitNumberController.dispose();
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
                    controller: barcodeController,
                    title: context.locale.barcodeNumber,
                    hintText: context.locale.inputBarcodeNumber,
                    readOnly: true,
                    validator: (val) {
                      return barcodeController.cannotEmpty(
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
                        isDisabled: state.type != AddProductType.submitNew,
                        options: categories.map((category) {
                          return category.category ?? "";
                        }).toList(),
                        selectedValue: state.category?.category,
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
                          if (state.category == null) {
                            return context.locale.cannotBeEmpty;
                          }

                          return null;
                        },
                      );
                    },
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  TextFormFieldWidget(
                    controller: productNameController,
                    title: context.locale.title,
                    hintText: context.locale.inputTitle,
                    readOnly: state.type != AddProductType.submitNew,
                    validator: (val) {
                      return productNameController.cannotEmpty(
                        context: context,
                      );
                    },
                    onChanged: (val) {
                      BlocProvider.of<AddProductCubit>(context).setProductName(
                        name: val,
                      );
                    },
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  TextFormFieldWidget(
                    controller: productDescriptionController,
                    title:
                        "${context.locale.description} (${context.locale.optional.toLowerCase()})",
                    hintText: context.locale.inputDescription,
                    maxLines: 3,
                    readOnly: state.type != AddProductType.submitNew,
                    onChanged: (val) {
                      BlocProvider.of<AddProductCubit>(context)
                          .setProductDescription(
                        description: val,
                      );
                    },
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: TextFormFieldWidget(
                          controller: weightPerUnitController,
                          title:
                              "${context.locale.weightPerItem} (${context.locale.optional.toLowerCase()})",
                          hintText: context.locale.inputWeight,
                          keyboardType: TextInputType.number,
                          readOnly: state.type != AddProductType.submitNew,
                          onChanged: (val) {
                            BlocProvider.of<AddProductCubit>(context)
                                .setWeightPerItem(
                              weight: val,
                            );
                          },
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: TextFormFieldWidget(
                          controller: weightUnitController,
                          title:
                              "${context.locale.weightUnit} (${context.locale.optional.toLowerCase()})",
                          hintText: context.locale.inputWeightUnit,
                          readOnly: state.type != AddProductType.submitNew,
                          onChanged: (val) {
                            BlocProvider.of<AddProductCubit>(context)
                                .setWeightUnit(
                              unit: val,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  if (state.type == AddProductType.submitNew &&
                      sl<SpaceService>().current.value == AppSpace.umkm)
                    _permitSection(context, state),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _permitSection(BuildContext context, AddProductState state) {
    final l = context.locale;
    final cubit = BlocProvider.of<AddProductCubit>(context);
    final labels = {
      UmkmPermit.none: l.permitNone,
      UmkmPermit.pirt: 'P-IRT',
      UmkmPermit.bpomMd: 'BPOM MD',
      UmkmPermit.bpomMl: 'BPOM ML',
      UmkmPermit.other: l.permitOther,
    };
    final selected = state.permitType.isEmpty ? null : state.permitType;
    final needsNumber =
        selected != null && selected != UmkmPermit.none;
    final selfMadeRequired = UmkmPermit.isTempBarcode(state.barcode);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        const Divider(),
        const SizedBox(height: 8),
        Text(
          l.umkmLegalTitle,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 4),
        Text(
          l.umkmLegalHint,
          style: const TextStyle(fontSize: 12, color: ColorConfig.textGrey3),
        ),
        const SizedBox(height: 10),
        StringDropdownWidget(
          title: l.permitType,
          hintText: l.selectPermitType,
          options: UmkmPermit.all.map((e) => labels[e]!).toList(),
          selectedValue: selected == null ? null : labels[selected],
          onChanged: (option) {
            final type = labels.entries
                .firstWhereOrNull((e) => e.value == option)
                ?.key;
            if (type == null) return;
            if (type == UmkmPermit.none) permitNumberController.clear();
            cubit.setPermitType(type);
          },
          validator: (_) {
            if (state.permitType.isEmpty) return l.cannotBeEmpty;
            return null;
          },
        ),
        if (needsNumber) ...[
          const SizedBox(height: 10),
          TextFormFieldWidget(
            controller: permitNumberController,
            title: l.permitNumber,
            hintText: l.inputPermitNumber,
            validator: (_) {
              return permitNumberController.cannotEmpty(context: context);
            },
            onChanged: cubit.setPermitNumber,
          ),
        ],
        const SizedBox(height: 6),
        FormField<bool>(
          validator: (_) {
            if (selfMadeRequired && !state.selfMade) {
              return l.selfMadeRequired;
            }
            return null;
          },
          builder: (field) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  value: state.selfMade,
                  title: Text(
                    l.selfMadeStatement,
                    style: const TextStyle(fontSize: 13),
                  ),
                  onChanged: (value) {
                    cubit.setSelfMade(value ?? false);
                    field.didChange(value);
                  },
                ),
                if (field.hasError)
                  Text(
                    field.errorText!,
                    style: const TextStyle(color: Colors.red, fontSize: 12),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
