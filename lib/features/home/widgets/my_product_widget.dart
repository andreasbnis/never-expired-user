import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/configs/route_config.dart';
import '../../../shared/configs/size_config.dart';
import '../../../shared/extensions/context_parsing.dart';
import '../../../shared/extensions/object_parsing.dart';
import '../../../shared/extensions/router_parsing.dart';
import '../../../shared/widgets/loadings/products_loading_widget.dart';
import '../../../shared/widgets/states/state_empty_widget.dart';
import '../../../shared/widgets/states/state_error_widget.dart';
import '../../product/presentation/cubit/my_products/my_products_cubit.dart';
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
            return Padding(
              padding: EdgeInsets.only(
                top: context.height * 0.1,
              ),
              child: StateErrorWidget(
                title: context.locale.failed(
                  context.locale.getProducts,
                ),
                description: state.error.message,
              ),
            );
          } else if (state is MyProductsLoaded) {
            if (state.products.isEmpty) {
              return Padding(
                padding: EdgeInsets.only(
                  top: context.height * 0.1,
                ),
                child: StateEmptyWidget(
                  buttonText: context.locale.addProduct,
                  onTapButton: () => _onAddProduct(context),
                ),
              );
            }

            return ListView.separated(
              itemCount: state.products.length,
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              separatorBuilder: (context, index) {
                return const Divider(
                  height: 40,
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
}
