import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/utils/date_picker_info.dart';
import '../../../../../../service_locator.dart';
import '../../../../../../shared/configs/color_config.dart';
import '../../../../../../shared/extensions/context_parsing.dart';
import '../../../../../../shared/extensions/validator_parsing.dart';
import '../../../../../../shared/widgets/dropdowns/string_dropdown_widget.dart';
import '../../../../../../shared/widgets/forms/date_form_field_widget.dart';
import '../../../../../../shared/widgets/forms/text_form_field_widget.dart';
import '../../../../data/models/location_model.dart';
import '../../../cubit/add_product/add_product_cubit.dart';
import '../../../cubit/product_locations/product_locations_cubit.dart';

class ThirdStepWidget extends StatefulWidget {
  const ThirdStepWidget({
    super.key,
  });

  @override
  State<ThirdStepWidget> createState() => _ThirdStepWidgetState();
}

class _ThirdStepWidgetState extends State<ThirdStepWidget> {
  @override
  void initState() {
    super.initState();

    _init();
  }

  void _init() {
    final productLocationState =
        BlocProvider.of<ProductLocationsCubit>(context).state;
    if (productLocationState is! ProductLocationsLoaded) {
      // if not loaded, get locations
      _onGetLocations();
    }
  }

  Future<void> _onGetLocations() async {
    BlocProvider.of<ProductLocationsCubit>(context).getLocations();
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
              key: state.thirdStepFormKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                children: [
                  TextFormFieldWidget(
                    controller: state.quantityController,
                    title: context.locale.quantity,
                    hintText: context.locale.inputQuantity,
                    keyboardType: TextInputType.number,
                    validator: (val) {
                      return state.quantityController.onlyNumber(
                        context: context,
                        isRequired: true,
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
                        child: DateFormFieldWidget(
                          controller: state.expiryDateController,
                          title: context.locale.expirationDate,
                          hintText: context.locale.inputWeightUnit,
                          onTap: () => _onSelectExpiryDate(state),
                        ),
                      ),
                      // TODO: Add increment & decrement date
                    ],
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
                        options: locations.map((location) {
                          return location.location ?? "";
                        }).toList(),
                        selectedValue: (state.locationController.text.isEmpty)
                            ? null
                            : state.locationController.text,
                        onChanged: (option) {
                          if (option == null) {
                            return;
                          }

                          // set location
                          final location = locations.firstWhereOrNull(
                            (element) => element.location == option,
                          );
                          if (location != null) {
                            BlocProvider.of<AddProductCubit>(context)
                                .setLocation(
                              location: location,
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
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _onSelectExpiryDate(AddProductState state) async {
    final result = await sl<DatePickerInfo>().selectDate(
      context: context,
      initialDate: state.expiryDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(
        const Duration(days: 10000),
      ),
    );

    if (result == null || result == state.expiryDate) {
      return;
    }

    // set expiry date
    BlocProvider.of<AddProductCubit>(context).setExpiryDate(
      date: result,
    );
  }
}
