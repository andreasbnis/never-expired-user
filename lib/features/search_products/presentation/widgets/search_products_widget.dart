import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../shared/configs/route_config.dart';
import '../../../../shared/configs/size_config.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/extensions/object_parsing.dart';
import '../../../../shared/widgets/loadings/products_loading_widget.dart';
import '../../../../shared/widgets/states/state_empty_widget.dart';
import '../../../../shared/widgets/states/state_error_widget.dart';
import '../../../home/widgets/my_product_item_widget.dart';
import '../../../product/data/models/product_model.dart';
import '../../../product/presentation/pages/product_details_page.dart';
import '../cubit/search_products/search_products_cubit.dart';

class SearchProductsWidget extends StatelessWidget {
  const SearchProductsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: context.width,
      child: BlocBuilder<SearchProductsCubit, SearchProductsState>(
        builder: (context, state) {
          if (state is SearchProductsInitial) {
            return Center(
              child: Text(
                context.locale.pleaseTypeSomething,
              ),
            );
          }
          if (state is SearchProductsError) {
            return StateErrorWidget(
              title: context.locale.failed(
                context.locale.getProducts,
              ),
              description: state.error.message,
            );
          } else if (state is SearchProductsLoaded) {
            if (state.products.isEmpty) {
              return const StateEmptyWidget();
            }

            return ListView.separated(
              itemCount: state.products.length,
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              primary: false,
              separatorBuilder: (context, index) {
                return const Divider(
                  height: 5,
                  thickness: 0.5,
                );
              },
              padding: EdgeInsets.only(
                bottom: SizeConfig.horizontalPadding,
              ),
              itemBuilder: (context, index) {
                final product = state.products[index];

                return MyProductItemWidget(
                  product: product,
                  isHideEditQuantityButton: true,
                  onTap: () {
                    _onProductDetails(
                      context: context,
                      product: product,
                    );
                  },
                );
              },
            );
          }

          return const ProductsLoadingWidget();
        },
      ),
    );
  }

  void _onProductDetails({
    required BuildContext context,
    required ProductModel product,
  }) {
    // go to search product details
    context.goNamed(
      RouteConfig.searchProductDetails.name,
      extra: {
        'params': ProductDetailsPageParams(
          product: product,
        ),
      },
    );
  }
}
