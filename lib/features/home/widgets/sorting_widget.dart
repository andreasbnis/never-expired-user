import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../shared/configs/color_config.dart';
import '../../../shared/configs/size_config.dart';
import '../../../shared/configs/text_style_config.dart';
import '../../../shared/extensions/context_parsing.dart';
import '../../../shared/extensions/product_sort_parsing.dart';
import '../../../shared/widgets/app_bars/app_bar_widget.dart';
import '../../../shared/widgets/buttons/normal_text_button_widget.dart';
import '../presentation/cubit/my_products_filter/my_products_filter_cubit.dart';
import 'filter_item_widget.dart';

class SortingWidget extends StatefulWidget {
  final ProductSort? activeSort;

  const SortingWidget({
    super.key,
    this.activeSort,
  });

  @override
  State<SortingWidget> createState() => _SortingWidgetState();
}

class _SortingWidgetState extends State<SortingWidget> {
  ProductSort? _selectedSort;

  @override
  void initState() {
    super.initState();

    _init();
  }

  void _init() {
    _selectedSort = widget.activeSort;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppBarWidget.bottomSheet(
          title: context.locale.sort,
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
                  context.locale.sort,
                  style: TextStyleConfig.title7,
                ),
                const SizedBox(
                  height: 8,
                ),
                Wrap(
                  spacing: 14,
                  runSpacing: 10,
                  children: [
                    // all option
                    FilterItemWidget(
                      title: context.locale.all,
                      isSelected: _selectedSort == null,
                      onTap: () {
                        _onSetSort(null);
                      },
                    ),
                    ...ProductSort.values.map((sort) {
                      final isSelected = _selectedSort == sort;

                      return FilterItemWidget(
                        title: sort.title(context),
                        isSelected: isSelected,
                        onTap: () {
                          _onSetSort(sort);
                        },
                      );
                    })
                  ],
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

  void _onSetSort(ProductSort? sort) {
    setState(() {
      _selectedSort = sort;
    });
  }

  void _onReset() {
    setState(() {
      _selectedSort = null;
    });
  }

  void _onConfirm() {
    BlocProvider.of<MyProductsFilterCubit>(context).setProductSort(
      _selectedSort,
    );

    // close this bottom sheet
    Navigator.of(context).pop();
  }
}
