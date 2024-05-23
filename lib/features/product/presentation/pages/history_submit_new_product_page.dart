import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../shared/configs/size_config.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/extensions/string_parsing.dart';
import '../../../../shared/widgets/app_bars/app_bar_widget.dart';
import '../../../../shared/widgets/loadings/products_loading_widget.dart';
import '../../../../shared/widgets/states/state_empty_widget.dart';
import '../cubit/submitted_new_products/submitted_new_products_cubit.dart';
import '../widgets/new_product_widget.dart';

class HistorySubmitNewProductPage extends StatefulWidget {
  const HistorySubmitNewProductPage({super.key});

  @override
  State<HistorySubmitNewProductPage> createState() =>
      _HistorySubmitNewProductPageState();
}

class _HistorySubmitNewProductPageState
    extends State<HistorySubmitNewProductPage> {
  @override
  void initState() {
    super.initState();

    _init();
  }

  void _init() {
    final submittedNewProductsState =
        BlocProvider.of<SubmittedNewProductsCubit>(context).state;
    if (submittedNewProductsState is! SubmittedNewProductsLoaded) {
      // if the state is not loaded, then get the submitted new products
      _onGetSubmittedNewProducts();
    }
  }

  Future<void> _onGetSubmittedNewProducts() async {
    BlocProvider.of<SubmittedNewProductsCubit>(context)
        .getSubmittedNewProductsList(
      limit: 100, // TODO: Customize the limit
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget.defaultAppBar(
        context: context,
        title: context.locale.historySubmitNewProduct.toCapitalizes(),
      ),
      body: BlocBuilder<SubmittedNewProductsCubit, SubmittedNewProductsState>(
        builder: (context, state) {
          if (state is SubmittedNewProductsLoaded) {
            if (state.products.isEmpty) {
              return SizedBox(
                width: context.width,
                child: const StateEmptyWidget(),
              );
            }

            return ListView.separated(
              itemCount: state.products.length,
              shrinkWrap: true,
              primary: false,
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.horizontalPadding,
              ),
              separatorBuilder: (context, index) {
                return const Divider(
                  height: 5,
                  thickness: 0.5,
                );
              },
              itemBuilder: (context, index) {
                final product = state.products[index];

                return NewProductWidget(
                  product: product,
                );
              },
            );
          } else if (state is SubmittedNewProductsError) {
            return Center(
              child: Text(state.error.toString()),
            );
          }

          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.horizontalPadding,
            ),
            child: const ProductsLoadingWidget(),
          );
        },
      ),
    );
  }
}
