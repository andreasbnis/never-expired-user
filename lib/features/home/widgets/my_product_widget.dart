import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/configs/route_config.dart';
import '../../../shared/configs/size_config.dart';
import '../../../shared/extensions/context_parsing.dart';
import '../../../shared/extensions/object_parsing.dart';
import '../../../shared/widgets/loadings/products_loading_widget.dart';
import '../../../shared/widgets/states/state_empty_widget.dart';
import '../../../shared/widgets/states/state_error_widget.dart';
import '../../ads/data/datasources/ads_key_config.dart';
import '../../ads/presentation/pages/ads_page.dart';
import '../../product/data/models/product_model.dart';
import '../../product/presentation/cubit/my_products/my_products_cubit.dart';
import '../../product/presentation/pages/product_details_page.dart';
import 'my_product_item_widget.dart';

class MyProductWidget extends StatelessWidget {
  const MyProductWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: context.width,
      child: BlocBuilder<MyProductsCubit, MyProductsState>(
        builder: (context, state) {
          if (state is MyProductsError) {
            return StateErrorWidget(
              title: context.locale.failed(
                context.locale.getProducts,
              ),
              description: state.error.message,
            );
          } else if (state is MyProductsLoaded) {
            if (state.products.isEmpty) {
              return StateEmptyWidget(
                buttonText: context.locale.addProduct,
                onTapButton: () => _onAddProduct(context),
              );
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
                  onTap: () => _onProductDetails(
                    context: context,
                    product: product,
                  ),
                );
              },
            );
          }

          return const ProductsLoadingWidget();
        },
      ),
    );
  }

  void _onAddProduct(BuildContext context) {
    // go to scan page
    context.goNamed(
      RouteConfig.scanProduct.name,
    );
  }

  void _onProductDetails({
    required BuildContext context,
    required ProductModel product,
  }) async {
    // show ads
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => AdsPage(
          params: AdsPageParams(
            adsKey: AdsKeyConfig.openingMyProduct,
          ),
        ),
      ),
    );

    // go to product details
    context.goNamed(
      RouteConfig.productDetails.name,
      extra: {
        'params': ProductDetailsPageParams(
          product: product,
        ),
      },
    );
  }
}
