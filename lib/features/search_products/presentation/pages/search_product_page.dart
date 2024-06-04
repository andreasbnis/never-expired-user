import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../../service_locator.dart';
import '../../../../shared/configs/size_config.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/extensions/product_sort_parsing.dart';
import '../../../../shared/widgets/app_bars/app_bar_widget.dart';
import '../../../product/data/models/product_model.dart';
import '../cubit/search_products/search_products_cubit.dart';
import '../cubit/search_products_filter/search_products_filter_cubit.dart';
import '../widgets/search_products_filter_widget.dart';
import '../widgets/search_products_widget.dart';

class SearchProductPage extends StatelessWidget {
  const SearchProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => sl<SearchProductsFilterCubit>(),
        ),
        BlocProvider(
          create: (context) => sl<SearchProductsCubit>(),
        ),
      ],
      child: const _Body(),
    );
  }
}

class _Body extends StatefulWidget {
  const _Body();

  @override
  State<_Body> createState() => __BodyState();
}

class __BodyState extends State<_Body> {
  final _refreshController = RefreshController(
    initialRefresh: false,
  );

  @override
  void dispose() {
    super.dispose();

    _refreshController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.closeKeyboard,
      child: BlocListener<SearchProductsFilterCubit, SearchProductsFilterState>(
        listener: (context, state) {
          // if filter changed, get my products
          _onGetMyProducts(
            categoryId: state.selectedCategory?.id,
            locationId: state.selectedLocation?.id,
            sort: state.productSort,
            searchText: state.searchText,
          );
        },
        child: Scaffold(
          appBar: AppBarWidget.defaultAppBar(
            context: context,
            title: context.locale.searchProducts,
          ),
          body: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.horizontalPadding,
            ),
            child: Column(
              children: [
                const SearchProductFilterWidget(),
                const SizedBox(
                  height: 10,
                ),
                Expanded(
                  child: SmartRefresher(
                    controller: _refreshController,
                    enablePullUp: true,
                    enablePullDown: true,
                    onRefresh: _onRefresh,
                    header: const ClassicHeader(
                      height: 30,
                      refreshingText: 'Loading',
                      refreshingIcon: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation(Colors.grey),
                        ),
                      ),
                      completeIcon: Icon(
                        Icons.done,
                        color: Colors.grey,
                      ),
                      completeText: 'Refresh Completed',
                    ),
                    onLoading: _onLoadMoreMyProducts,
                    footer: ClassicFooter(
                      loadStyle: LoadStyle.ShowWhenLoading,
                      onClick: () {
                        _refreshController.requestLoading();
                      },
                      height: 30,
                      failedText: 'Load Failed!',
                      canLoadingText: 'release to load more',
                      // noDataText: AppLocalizations.of(context)!.allDataHaveBeenLoaded,
                      idleText: 'pull up load',
                      loadingText: 'Loading...',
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
                    child: const SearchProductsWidget(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _onRefresh() async {
    try {
      await _onRefreshGetMyProducts();

      _refreshController.refreshCompleted();
    } catch (error) {
      _refreshController.refreshFailed();
    }
  }

  Future<void> _onRefreshGetMyProducts() async {
    try {
      final state = BlocProvider.of<SearchProductsCubit>(context).state;

      if (state is SearchProductsLoaded) {
        // if state is loaded, get my products and set loaded state
        final result =
            await BlocProvider.of<SearchProductsCubit>(context).loadMore(
          categoryId: state.categoryId,
          locationId: state.locationId,
          sort: state.sort,
          lastProductId: null,
        );

        // set state
        BlocProvider.of<SearchProductsCubit>(context).setState(
          SearchProductsLoaded(
            products: result,
            categoryId: state.categoryId,
            limit: BlocProvider.of<SearchProductsCubit>(context).limit,
            locationId: state.locationId,
            sort: state.sort,
            lastProductId: result.isEmpty ? null : result.last.id,
          ),
        );
      } else {
        // init get search products
        await _onGetMyProducts();
      }
    } catch (_) {
      rethrow;
    }
  }

  Future<void> _onGetMyProducts({
    String? categoryId,
    String? locationId,
    ProductSort? sort,
    String? searchText,
  }) async {
    await BlocProvider.of<SearchProductsCubit>(context).init(
      categoryId: categoryId,
      locationId: locationId,
      sort: sort,
      searchText: searchText,
    );
  }

  Future<void> _onLoadMoreMyProducts() async {
    try {
      final products = await _onLoadMoreGetMyProducts();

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

  Future<List<ProductModel>?> _onLoadMoreGetMyProducts() async {
    try {
      final state = BlocProvider.of<SearchProductsCubit>(context).state;

      List<ProductModel>? products;
      if (state is SearchProductsLoaded) {
        products = await BlocProvider.of<SearchProductsCubit>(context).loadMore(
          categoryId: state.categoryId,
          locationId: state.locationId,
          sort: state.sort,
          lastProductId: state.lastProductId,
        );

        if (products.isNotEmpty) {
          // set state
          BlocProvider.of<SearchProductsCubit>(context).setState(
            SearchProductsLoaded(
              products: state.products + products,
              limit: BlocProvider.of<SearchProductsCubit>(context).limit,
              lastProductId: products.isEmpty ? null : products.last.id,
              categoryId: state.categoryId,
              locationId: state.locationId,
              sort: state.sort,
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
