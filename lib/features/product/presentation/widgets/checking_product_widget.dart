import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../service_locator.dart';
import '../../data/models/product_model.dart';
import '../../../../shared/configs/route_config.dart';
import '../../../../shared/configs/size_config.dart';
import '../../../../shared/configs/text_style_config.dart';
import '../../../../shared/extensions/add_product_type_parsing.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/extensions/object_parsing.dart';
import '../../../../shared/extensions/string_parsing.dart';
import '../../../../shared/widgets/app_bars/app_bar_widget.dart';
import '../../../../shared/widgets/states/state_empty_widget.dart';
import '../../../../shared/widgets/states/state_error_widget.dart';
import '../../../home/widgets/my_product_item_widget.dart';
import '../../data/models/product_model.dart';
import '../cubit/checking_product/checking_product_cubit.dart';
import '../pages/add_product/add_product_page.dart';
import '../pages/product_details_page.dart';

class CheckingProductWidget extends StatelessWidget {
  final String barcode;

  const CheckingProductWidget({
    super.key,
    required this.barcode,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<CheckingProductCubit>(),
      child: _Body(
        barcode: barcode,
      ),
    );
  }
}

class _Body extends StatefulWidget {
  final String barcode;

  const _Body({
    required this.barcode,
  });

  @override
  State<_Body> createState() => __BodyState();
}

class __BodyState extends State<_Body> {
  @override
  void initState() {
    super.initState();

    // check available product in database
    _onCheckingProduct();
  }

  Future<void> _onCheckingProduct() async {
    await BlocProvider.of<CheckingProductCubit>(context).onCheckingProduct(
      widget.barcode,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: context.height * 0.95,
      child: BlocConsumer<CheckingProductCubit, CheckingProductState>(
        listener: (context, state) {
          if (state is CheckingProductLoaded) {
            final myProducts = state.myProducts;
            final globalProduct = state.globalProduct;

            if (myProducts != null &&
                myProducts.isNotEmpty &&
                myProducts.length == 1) {
              // if only one product found, go to product details page
              SchedulerBinding.instance.addPostFrameCallback((_) {
                _onGoToPage(
                  route: RouteConfig.productDetails,
                  arguments: ProductDetailsPageParams(
                    product: myProducts.first,
                  ),
                );
              });

              return;
            }

            if (globalProduct != null) {
              // go to add product page
              SchedulerBinding.instance.addPostFrameCallback((_) async {
                if (globalProduct.isRecalled &&
                    !await _confirmRecalled(globalProduct)) {
                  return;
                }
                _onGoToPage(
                  route: RouteConfig.addProduct,
                  arguments: AddProductPageParams(
                    product: globalProduct,
                    addProductType: AddProductType.add,
                  ),
                );
              });

              return;
            }
          }
        },
        builder: (context, state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppBarWidget.bottomSheet(
                title: context.locale.checkingProduct.toCapitalizes(),
                context: context,
                iconColor: Colors.black,
                titleColor: Colors.black,
              ),
              if (state is CheckingProductLoaded) ...[
                if (state.myProducts != null &&
                    state.myProducts!.isNotEmpty) ...[
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.symmetric(
                        horizontal: SizeConfig.horizontalPadding,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(
                            height: 20,
                          ),
                          Text(
                            context.locale.yourProducts,
                            style: TextStyleConfig.title2,
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          ListView.separated(
                            itemCount: state.myProducts!.length,
                            shrinkWrap: true,
                            primary: false,
                            separatorBuilder: (context, index) {
                              return const Divider(
                                height: 5,
                                thickness: 0.5,
                              );
                            },
                            physics: const NeverScrollableScrollPhysics(),
                            padding: EdgeInsets.only(
                              bottom: context.paddingBottom,
                            ),
                            itemBuilder: (context, index) {
                              final product = state.myProducts![index];

                              return MyProductItemWidget(
                                product: product,
                                isHideEditQuantityButton: true,
                                onTap: () {
                                  _onProductDetails(
                                    product: product,
                                  );
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ] else ...[
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                      ),
                      child: Center(
                        child: StateEmptyWidget(
                          title:
                              '${context.locale.product} "${widget.barcode}" ${context.locale.notFound}',
                          buttonText: context.locale.addNewProduct,
                          onTapButton: () {
                            _onGoToPage(
                              route: RouteConfig.addProduct,
                              arguments: AddProductPageParams(
                                product: ProductModel(
                                  barcode: widget.barcode,
                                ),
                                addProductType: AddProductType.submitNew,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ]
              ] else if (state is CheckingProductError) ...[
                Expanded(
                  child: Center(
                    child: StateErrorWidget(
                      title: state.error.message,
                    ),
                  ),
                ),
              ] else ...[
                const Expanded(
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                ),
              ]
            ],
          );
        },
      ),
    );
  }

  void _onGoToPage({
    required RouteConfig route,
    Object? arguments,
  }) {
    // close this page
    Navigator.of(context).pop();

    // go to the page
    context.goNamed(
      route.name,
      extra: {
        'params': arguments,
      },
    );
  }

  void _onProductDetails({
    required ProductModel product,
  }) {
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

  /// Peringatan saat barang yang di-scan sedang di-recall.
  Future<bool> _confirmRecalled(ProductModel product) async {
    final locale = context.locale;
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.report, color: Color(0xFFB3261E)),
        title: Text(locale.recallTitle),
        content: Text(
          '${product.name ?? ''}\n\n'
          '${product.recall?['reason'] ?? ''}\n\n${locale.recallAdvice}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(locale.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(locale.recallRecordAnyway),
          ),
        ],
      ),
    );
    return result == true;
  }
}
