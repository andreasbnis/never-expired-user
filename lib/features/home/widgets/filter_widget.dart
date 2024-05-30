import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../shared/configs/color_config.dart';
import '../../../shared/configs/size_config.dart';
import '../../../shared/configs/text_style_config.dart';
import '../../../shared/extensions/context_parsing.dart';
import '../../../shared/widgets/app_bars/app_bar_widget.dart';
import '../../../shared/widgets/buttons/normal_text_button_widget.dart';
import '../../product/data/models/category_model.dart';
import '../../product/data/models/location_model.dart';
import '../../product/presentation/cubit/product_category/product_category_cubit.dart';
import '../../product/presentation/cubit/product_locations/product_locations_cubit.dart';
import '../presentation/cubit/my_products_filter/my_products_filter_cubit.dart';
import 'filter_item_widget.dart';

class FilterWidget extends StatefulWidget {
  final CategoryModel? activeSelectedCategory;
  final LocationModel? activeSelectedLocation;

  const FilterWidget({
    super.key,
    this.activeSelectedCategory,
    this.activeSelectedLocation,
  });

  @override
  State<FilterWidget> createState() => _FilterWidgetState();
}

class _FilterWidgetState extends State<FilterWidget> {
  CategoryModel? _selectedCategory;
  LocationModel? _selectedLocation;

  @override
  void initState() {
    super.initState();

    _init();
  }

  void _init() {
    _selectedCategory = widget.activeSelectedCategory;
    _selectedLocation = widget.activeSelectedLocation;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppBarWidget.bottomSheet(
          title: context.locale.filter,
          context: context,
          iconColor: Colors.black,
          titleColor: Colors.black,
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.horizontalPadding,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 15,
                ),
                Text(
                  context.locale.category,
                  style: TextStyleConfig.title7,
                ),
                const SizedBox(
                  height: 8,
                ),
                BlocBuilder<ProductCategoryCubit, ProductCategoryState>(
                  builder: (context, state) {
                    if (state is ProductCategoryLoaded) {
                      return Wrap(
                        spacing: 14,
                        runSpacing: 10,
                        children: [
                          // all option
                          FilterItemWidget(
                            title: context.locale.all,
                            isSelected: _selectedCategory == null,
                            onTap: () {
                              _onSetCategory(null);
                            },
                          ),
                          ...List.generate(
                            state.categories.length,
                            (index) {
                              final category = state.categories[index];
                              final isSelected =
                                  _selectedCategory?.id == category.id;

                              return FilterItemWidget(
                                title: category.category ?? '',
                                isSelected: isSelected,
                                onTap: () {
                                  _onSetCategory(category);
                                },
                              );
                            },
                          ),
                        ],
                      );
                    }

                    return const SizedBox.shrink();
                  },
                ),
                const SizedBox(
                  height: 20,
                ),
                Text(
                  context.locale.location,
                  style: TextStyleConfig.title7,
                ),
                const SizedBox(
                  height: 8,
                ),
                BlocBuilder<ProductLocationsCubit, ProductLocationsState>(
                  builder: (context, state) {
                    if (state is ProductLocationsLoaded) {
                      return Wrap(
                        spacing: 14,
                        runSpacing: 10,
                        children: [
                          // all option
                          FilterItemWidget(
                            title: context.locale.all,
                            isSelected: _selectedLocation == null,
                            onTap: () {
                              _onSetLocation(null);
                            },
                          ),
                          ...List.generate(
                            state.locations.length,
                            (index) {
                              final location = state.locations[index];
                              final isSelected =
                                  _selectedLocation?.id == location.id;

                              return FilterItemWidget(
                                title: location.location ?? '',
                                isSelected: isSelected,
                                onTap: () {
                                  _onSetLocation(location);
                                },
                              );
                            },
                          ),
                        ],
                      );
                    }

                    return const SizedBox.shrink();
                  },
                ),
              ],
            ),
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.horizontalPadding,
          ),
          child: Row(
            children: [
              Expanded(
                child: NormalTextButtonWidget(
                  text: context.locale.reset,
                  backgroundColor: Colors.transparent,
                  borderColor: ColorConfig.main,
                  textColor: ColorConfig.main,
                  onTap: _onReset,
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                child: NormalTextButtonWidget(
                  text: context.locale.confirm,
                  onTap: _onConfirm,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(
          height: 20,
        ),
      ],
    );
  }

  void _onSetCategory(CategoryModel? category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  void _onSetLocation(LocationModel? location) {
    setState(() {
      _selectedLocation = location;
    });
  }

  void _onReset() {
    setState(() {
      _selectedCategory = null;
      _selectedLocation = null;
    });
  }

  void _onConfirm() {
    BlocProvider.of<MyProductsFilterCubit>(context).setCategory(
      _selectedCategory,
    );

    BlocProvider.of<MyProductsFilterCubit>(context).setLocation(
      _selectedLocation,
    );

    // close this bottom sheet
    Navigator.of(context).pop();
  }
}
