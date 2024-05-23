import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../shared/configs/route_config.dart';
import '../../../../shared/extensions/bottom_navigation_item_parsing.dart';
import '../../../../shared/extensions/router_parsing.dart';
import '../../../../shared/widgets/box_shadow/box_shadows.dart';
import '../../../product/presentation/cubit/product_category/product_category_cubit.dart';
import '../../../product/presentation/cubit/product_locations/product_locations_cubit.dart';
import '../../../setting/presentation/cubit/profile/profile_cubit.dart';
import '../cubit/bottom_navigation/bottom_navigation_cubit.dart';
import '../widgets/bottom_navigation_item_widget.dart';

class MainPageParams {
  final BottomNavigationItem? bottomNavigation;

  const MainPageParams({
    this.bottomNavigation,
  });
}

class MainPage extends StatefulWidget {
  final MainPageParams? params;

  const MainPage({
    super.key,
    this.params,
  });

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  void initState() {
    super.initState();

    _init();
  }

  void _init() {
    // init bottom navigation
    if (widget.params?.bottomNavigation != null) {
      BlocProvider.of<BottomNavigationCubit>(context).init(
        selectedItem: widget.params?.bottomNavigation,
      );
    }

    final profileState = BlocProvider.of<ProfileCubit>(context).state;
    if (profileState is! ProfileLoaded) {
      // if profile state is not loaded, get profile
      _onGetProfile();
    }

    final productCategoriesState =
        BlocProvider.of<ProductCategoryCubit>(context).state;
    if (productCategoriesState is! ProductCategoryLoaded) {
      // if product categories state is not loaded, get categories
      _onGetCategories();
    }

    final productLocationsState =
        BlocProvider.of<ProductLocationsCubit>(context).state;
    if (productLocationsState is! ProductLocationsLoaded) {
      // if product locations state is not loaded, get locations
      _onGetLocations();
    }
  }

  Future<void> _onGetCategories() async {
    // get product categories
    BlocProvider.of<ProductCategoryCubit>(context).getCategories();
  }

  Future<void> _onGetLocations() async {
    // get product locations
    BlocProvider.of<ProductLocationsCubit>(context).getLocations();
  }

  Future<void> _onGetProfile() async {
    await BlocProvider.of<ProfileCubit>(context).getProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<BottomNavigationCubit, BottomNavigationState>(
        builder: (context, state) {
          return Column(
            children: [
              Expanded(
                child: state.currentItem.bodyWidget,
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(12),
                  ),
                  boxShadow: [
                    BoxShadows.defaultShadow,
                  ],
                ),
                child: Row(
                  children: BottomNavigationItem.values.map((item) {
                    return BottomNavigationItemWidget(
                      item: item,
                      isActive: item == state.currentItem,
                      onTap: (selectedItem) {
                        if (selectedItem == BottomNavigationItem.scan) {
                          // go to scan page
                          context.goNamed(RouteConfig.scanProduct.name);

                          // DEV: FOR GO TO ADD PRODUCT PAGE
                          // context.goNamed(
                          //   RouteConfig.addProduct.name,
                          //   extra: {
                          //     'params': const AddProductPageParams(
                          //       product: ProductModel(
                          //         barcode: "1213432564",
                          //       ),
                          //       addProductType: AddProductType.submitNew,
                          //     ),
                          //   },
                          // );
                        } else {
                          BlocProvider.of<BottomNavigationCubit>(context)
                              .onChanged(selectedItem);
                        }
                      },
                    );
                  }).toList(),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
