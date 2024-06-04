import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/configs/color_config.dart';
import '../../../shared/configs/route_config.dart';
import '../../../shared/configs/text_style_config.dart';
import '../../../shared/extensions/context_parsing.dart';
import '../../../shared/extensions/router_parsing.dart';
import '../../../shared/extensions/string_parsing.dart';
import '../presentation/cubit/my_products_filter/my_products_filter_cubit.dart';
import 'filter_widget.dart';
import 'sorting_widget.dart';

class MyProductFilterWidget extends StatefulWidget {
  const MyProductFilterWidget({super.key});

  @override
  State<MyProductFilterWidget> createState() => _MyProductFilterWidgetState();
}

class _MyProductFilterWidgetState extends State<MyProductFilterWidget> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        BlocBuilder<MyProductsFilterCubit, MyProductsFilterState>(
          builder: (context, state) {
            return InkWell(
              onTap: _onFilter,
              child: Container(
                padding: const EdgeInsets.all(8),
                width: context.width * 0.25,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: ColorConfig.textGrey1,
                  ),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        (state.selectedCategory?.category ?? context.locale.all)
                            .toCapitalize(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyleConfig.description5.copyWith(
                          color: ColorConfig.black3,
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    const Icon(
                      Icons.keyboard_arrow_down,
                      color: ColorConfig.textGrey1,
                    )
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(
          width: 10,
        ),
        Expanded(
          child: InkWell(
            onTap: _onSearchProducts,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border.all(
                  color: ColorConfig.textGrey1,
                ),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.search,
                    color: ColorConfig.textGrey1,
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  Expanded(
                    child: Text(
                      context.locale.searchProducts,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyleConfig.description5.copyWith(
                        color: ColorConfig.black3,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(
          width: 10,
        ),
        InkWell(
          onTap: _onSort,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              border: Border.all(
                color: ColorConfig.textGrey1,
              ),
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Icon(
              Icons.sort,
              color: ColorConfig.black3,
              textDirection: TextDirection.rtl,
            ),
          ),
        ),
      ],
    );
  }

  void _onFilter() async {
    // show bottom sheet
    await context.showDialog(
      child: SizedBox(
        height: context.height * 0.7,
        child: BlocBuilder<MyProductsFilterCubit, MyProductsFilterState>(
          builder: (context, state) {
            return FilterWidget(
              activeCategory: state.selectedCategory,
              activeLocation: state.selectedLocation,
              onConfirm: (category, location) {
                BlocProvider.of<MyProductsFilterCubit>(context).setCategory(
                  category,
                );

                BlocProvider.of<MyProductsFilterCubit>(context).setLocation(
                  location,
                );
              },
            );
          },
        ),
      ),
    );
  }

  void _onSearchProducts() {
    context.goNamed(RouteConfig.searchProduct.name);
  }

  void _onSort() async {
    // show bottom sheet
    await context.showDialog(
      child: SizedBox(
        height: context.height * 0.7,
        child: BlocBuilder<MyProductsFilterCubit, MyProductsFilterState>(
          builder: (context, state) {
            return SortingWidget(
              activeSort: state.productSort,
              onConfirm: (sort) {
                BlocProvider.of<MyProductsFilterCubit>(context).setProductSort(
                  sort,
                );
              },
            );
          },
        ),
      ),
    );
  }
}
