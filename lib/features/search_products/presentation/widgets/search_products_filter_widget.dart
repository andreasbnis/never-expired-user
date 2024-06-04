import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../shared/configs/color_config.dart';
import '../../../../shared/configs/text_style_config.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/extensions/string_parsing.dart';
import '../../../../shared/widgets/forms/search_form_field_widget.dart';
import '../../../home/widgets/filter_widget.dart';
import '../../../home/widgets/sorting_widget.dart';
import '../cubit/search_products_filter/search_products_filter_cubit.dart';

class SearchProductFilterWidget extends StatefulWidget {
  const SearchProductFilterWidget({super.key});

  @override
  State<SearchProductFilterWidget> createState() =>
      _SearchProductFilterWidgetState();
}

class _SearchProductFilterWidgetState extends State<SearchProductFilterWidget> {
  final _searchTextController = TextEditingController();

  @override
  void dispose() {
    super.dispose();

    _searchTextController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        BlocBuilder<SearchProductsFilterCubit, SearchProductsFilterState>(
          builder: (context, state) {
            return InkWell(
              onTap: _onFilter,
              child: Container(
                padding: const EdgeInsets.all(11),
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
          child: SearchFormFieldWidget(
            controller: _searchTextController,
            hintText: context.locale.searchProducts,
            autoFocus: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 0,
            ),
            borderRadius: BorderRadius.circular(4),
            onChanged: (_) => _onSearchProducts(),
            onClear: () => _onSearchProducts(),
          ),
        ),
        const SizedBox(
          width: 10,
        ),
        InkWell(
          onTap: _onSort,
          child: Container(
            padding: const EdgeInsets.all(11),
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
    final searchProductsState =
        BlocProvider.of<SearchProductsFilterCubit>(context).state;
    final activeCategory = searchProductsState.selectedCategory;
    final activeLocation = searchProductsState.selectedLocation;

    // show bottom sheet
    await context.showDialog(
      child: SizedBox(
        height: context.height * 0.7,
        child: FilterWidget(
          activeCategory: activeCategory,
          activeLocation: activeLocation,
          onConfirm: (category, location) {
            BlocProvider.of<SearchProductsFilterCubit>(context).setCategory(
              category,
            );

            BlocProvider.of<SearchProductsFilterCubit>(context).setLocation(
              location,
            );
          },
        ),
      ),
    );
  }

  void _onSearchProducts() {
    BlocProvider.of<SearchProductsFilterCubit>(context).setSearchText(
      _searchTextController.text.isEmpty ? null : _searchTextController.text,
    );
  }

  void _onSort() async {
    final searchProductsState =
        BlocProvider.of<SearchProductsFilterCubit>(context).state;
    final activeSort = searchProductsState.productSort;

    // show bottom sheet
    await context.showDialog(
      child: SizedBox(
        height: context.height * 0.7,
        child: SortingWidget(
          activeSort: activeSort,
          onConfirm: (sort) {
            BlocProvider.of<SearchProductsFilterCubit>(context).setProductSort(
              sort,
            );
          },
        ),
      ),
    );
  }
}
