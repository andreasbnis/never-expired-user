import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../../shared/configs/size_config.dart';
import '../../../../shared/configs/text_style_config.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/extensions/product_sort_parsing.dart';
import '../../../../shared/widgets/app_bars/app_bar_widget.dart';
import '../../../../shared/widgets/loadings/shimmer_loading.dart';
import '../../../product/data/models/product_model.dart';
import '../../../product/presentation/cubit/my_products/my_products_cubit.dart';
import '../../../setting/presentation/cubit/profile/profile_cubit.dart';
import '../../widgets/my_product_filter_widget.dart';
import '../../widgets/my_product_widget.dart';
import '../../widgets/dashboard_view.dart';
import '../../../../core/space/space_service.dart';
import '../../../../service_locator.dart';
import '../../../../shared/extensions/bottom_navigation_item_parsing.dart';
import '../../../main/presentation/cubit/bottom_navigation/bottom_navigation_cubit.dart';
import '../cubit/my_products_filter/my_products_filter_cubit.dart';

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _refreshController = RefreshController(
    initialRefresh: false,
  );

  // 0 = Ringkasan (dashboard), 1 = Inventaris (daftar batch)
  int _tab = 0;

  @override
  void initState() {
    super.initState();

    _init();
  }

  void _init() {
    final myProductsState = BlocProvider.of<MyProductsCubit>(context).state;
    if (myProductsState is! MyProductsLoaded) {
      // if my products state is not loaded, get my products
      _onGetMyProducts();
    }
  }

  Future<void> _onGetMyProducts({
    String? categoryId,
    String? locationId,
    ProductSort? sort,
  }) async {
    await BlocProvider.of<MyProductsCubit>(context).init(
      categoryId: categoryId,
      locationId: locationId,
      sort: sort,
    );
  }

  @override
  void dispose() {
    super.dispose();

    _refreshController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<MyProductsFilterCubit, MyProductsFilterState>(
      listener: (context, state) {
        // if filter changed, get my products
        _onGetMyProducts(
          categoryId: state.selectedCategory?.id,
          locationId: state.selectedLocation?.id,
          sort: state.productSort,
        );
      },
      child: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          String title = "Hi, ";
          Widget? titleWidget;

          if (state is ProfileLoading) {
            titleWidget = Row(
              children: [
                Text(
                  title,
                  style: TextStyleConfig.title4,
                ),
                Expanded(
                  child: ShimmerLoading.circular(
                    height: 20,
                    width: context.width,
                    shapeBorder: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(
                        Radius.circular(10),
                      ),
                    ),
                  ),
                ),
              ],
            );
          } else if (state is ProfileLoaded) {
            title += "${state.user.name}";
          } else {
            title += context.locale.welcomeBack;
          }

          return Scaffold(
            appBar: AppBarWidget.defaultAppBar(
              titleWidget: titleWidget,
              title: title,
              context: context,
            ),
            body: Column(
              children: [
                _spaceSwitcher(context),
                _tabSwitcher(context),
                Expanded(
                  child: _tab == 0
                      ? DashboardView(
                          onOpenInventory: () => setState(() => _tab = 1),
                          onScan: () {
                            BlocProvider.of<BottomNavigationCubit>(context)
                                .onChanged(BottomNavigationItem.scan);
                          },
                        )
                      : _inventory(context),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  /// Pilihan ruang: Pribadi / UMKM (data terpisah).
  Widget _spaceSwitcher(BuildContext context) {
    final service = sl<SpaceService>();
    return ValueListenableBuilder<AppSpace>(
      valueListenable: service.current,
      builder: (context, space, _) {
        Widget chip(AppSpace value, String label, IconData icon) {
          final selected = space == value;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              avatar: Icon(
                icon,
                size: 18,
                color: selected ? Colors.white : const Color(0xFF0F766E),
              ),
              label: Text(label),
              selected: selected,
              showCheckmark: false,
              selectedColor: const Color(0xFF0F766E),
              labelStyle: TextStyle(
                color: selected ? Colors.white : const Color(0xFF1B1F1D),
                fontWeight: FontWeight.w600,
              ),
              onSelected: (_) async {
                await service.change(value);
                if (!mounted) return;
                BlocProvider.of<MyProductsCubit>(this.context).init();
              },
            ),
          );
        }

        return Padding(
          padding: EdgeInsets.fromLTRB(
            SizeConfig.horizontalPadding,
            0,
            SizeConfig.horizontalPadding,
            6,
          ),
          child: Row(
            children: [
              chip(AppSpace.pribadi, context.locale.spacePersonal,
                  Icons.home_outlined),
              chip(AppSpace.umkm, context.locale.spaceBusiness,
                  Icons.storefront_outlined),
            ],
          ),
        );
      },
    );
  }

  Widget _tabSwitcher(BuildContext context) {
    Widget tab(int index, String label) {
      final selected = _tab == index;
      return Expanded(
        child: GestureDetector(
          onTap: () => setState(() => _tab = index),
          child: Container(
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: selected ? Colors.white : Colors.transparent,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                color: selected
                    ? const Color(0xFF134E4A)
                    : const Color(0xFF5B635F),
              ),
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.fromLTRB(
        SizeConfig.horizontalPadding,
        4,
        SizeConfig.horizontalPadding,
        8,
      ),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: const Color(0xFFE6E9E7),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            tab(0, context.locale.summary),
            tab(1, context.locale.inventory),
          ],
        ),
      ),
    );
  }

  Widget _inventory(BuildContext context) {
    return Padding(
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.horizontalPadding,
              ),
              child: Column(
                children: [
                  const MyProductFilterWidget(),
                  const SizedBox(
                    height: 10,
                  ),
                  Expanded(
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
                      onLoading: _onLoadMoreMyProducts,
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
                      child: const MyProductWidget(),
                    ),
                  ),
                ],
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
      final state = BlocProvider.of<MyProductsCubit>(context).state;

      if (state is MyProductsLoaded) {
        // if state is loaded, get my products and set loaded state
        final result = await BlocProvider.of<MyProductsCubit>(context).loadMore(
          categoryId: state.categoryId,
          locationId: state.locationId,
          sort: state.sort,
          lastProductId: null,
        );

        // set state
        BlocProvider.of<MyProductsCubit>(context).setState(
          MyProductsLoaded(
            products: result,
            categoryId: state.categoryId,
            limit: BlocProvider.of<MyProductsCubit>(context).limit,
            locationId: state.locationId,
            sort: state.sort,
            lastProductId: result.isEmpty ? null : result.last.id,
          ),
        );
      } else {
        // init get my products
        await _onGetMyProducts();
      }
    } catch (_) {
      rethrow;
    }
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
      final state = BlocProvider.of<MyProductsCubit>(context).state;

      List<ProductModel>? products;
      if (state is MyProductsLoaded) {
        products = await BlocProvider.of<MyProductsCubit>(context).loadMore(
          categoryId: state.categoryId,
          locationId: state.locationId,
          sort: state.sort,
          lastProductId: state.lastProductId,
        );

        if (products.isNotEmpty) {
          // set state
          BlocProvider.of<MyProductsCubit>(context).setState(
            MyProductsLoaded(
              products: state.products + products,
              limit: BlocProvider.of<MyProductsCubit>(context).limit,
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
