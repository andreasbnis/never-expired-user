import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../../shared/configs/size_config.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/extensions/object_parsing.dart';
import '../../../../shared/extensions/string_parsing.dart';
import '../../../../shared/widgets/app_bars/app_bar_widget.dart';
import '../../../../shared/widgets/loadings/products_loading_widget.dart';
import '../../../../shared/widgets/states/state_empty_widget.dart';
import '../../../../shared/widgets/states/state_error_widget.dart';
import '../../data/models/product_model.dart';
import '../../domain/entities/product_entity.dart';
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
  final _refreshController = RefreshController(
    initialRefresh: false,
  );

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
    await BlocProvider.of<SubmittedNewProductsCubit>(context)
        .getSubmittedNewProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget.defaultAppBar(
        context: context,
        title: context.locale.historySubmitNewProduct.toCapitalizes(),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.horizontalPadding,
        ),
        child: SmartRefresher(
          controller: _refreshController,
          enablePullUp: true,
          enablePullDown: true,
          onRefresh: _onRefresh,
          header: ClassicHeader(
            height: 30,
            refreshingText: context.locale.loading,
            refreshingIcon: const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation(Colors.grey),
              ),
            ),
            completeIcon: const Icon(
              Icons.done,
              color: Colors.grey,
            ),
            completeText: context.locale.refreshCompleted,
          ),
          onLoading: _onLoadMoreSubmittedNewProducts,
          footer: ClassicFooter(
            loadStyle: LoadStyle.ShowWhenLoading,
            onClick: () {
              _refreshController.requestLoading();
            },
            height: 30,
            failedText: '${context.locale.loadFailed}!',
            canLoadingText: context.locale.releaseToLoadMore,
            noDataText: context.locale.allDataHaveBeenLoaded,
            idleText: context.locale.pullUpLoad,
            loadingText: '${context.locale.loading}...',
            loadingIcon: const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation(
                  Colors.grey,
                ),
              ),
            ),
          ),
          child:
              BlocBuilder<SubmittedNewProductsCubit, SubmittedNewProductsState>(
            builder: (context, state) {
              if (state is SubmittedNewProductsLoaded) {
                if (state.products.isEmpty) {
                  return const StateEmptyWidget();
                }

                return ListView.separated(
                  itemCount: state.products.length,
                  shrinkWrap: true,
                  primary: false,
                  physics: const NeverScrollableScrollPhysics(),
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
                return StateErrorWidget(
                  title: context.locale.failed(
                    context.locale.getProducts,
                  ),
                  description: state.error.message,
                );
              }

              return const ProductsLoadingWidget();
            },
          ),
        ),
      ),
    );
  }

  Future<void> _onRefresh() async {
    try {
      await _onRefreshGetSubmittedNewProducts();

      _refreshController.refreshCompleted();
    } catch (error) {
      _refreshController.refreshFailed();
    }
  }

  Future<void> _onRefreshGetSubmittedNewProducts() async {
    try {
      final state = BlocProvider.of<SubmittedNewProductsCubit>(context).state;

      if (state is SubmittedNewProductsLoaded) {
        // if state is loaded, get my products and set loaded state
        final result =
            await BlocProvider.of<SubmittedNewProductsCubit>(context).loadMore(
          lastProductId: null,
        );

        // set state
        BlocProvider.of<SubmittedNewProductsCubit>(context).setState(
          SubmittedNewProductsLoaded(
            products: result,
            limit: BlocProvider.of<SubmittedNewProductsCubit>(context).limit,
            lastProductId: result.isEmpty ? null : result.last.id,
          ),
        );
      } else {
        // init get submitted new products
        await _onGetSubmittedNewProducts();
      }
    } catch (_) {
      rethrow;
    }
  }

  Future<void> _onLoadMoreSubmittedNewProducts() async {
    try {
      final products = await _onLoadMoreGetSubmittedNewProducts();

      if (products == null) {
        // if null, stop process
        return;
      }

      if (products.isEmpty) {
        _refreshController.loadNoData();
      } else {
        _refreshController.loadComplete();
      }
    } catch (_) {
      _refreshController.loadFailed();
    }
  }

  Future<List<ProductEntity>?> _onLoadMoreGetSubmittedNewProducts() async {
    try {
      final state = BlocProvider.of<SubmittedNewProductsCubit>(context).state;

      List<ProductModel>? products;
      if (state is SubmittedNewProductsLoaded) {
        products =
            await BlocProvider.of<SubmittedNewProductsCubit>(context).loadMore(
          lastProductId: state.lastProductId,
        );

        if (products.isNotEmpty) {
          // set state
          BlocProvider.of<SubmittedNewProductsCubit>(context).setState(
            SubmittedNewProductsLoaded(
              products: state.products + products,
              limit: BlocProvider.of<SubmittedNewProductsCubit>(context).limit,
              lastProductId: products.isEmpty ? null : products.last.id,
            ),
          );
        }
      }

      return products;
    } catch (_) {
      rethrow;
    }
  }
}
