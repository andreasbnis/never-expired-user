import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../shared/configs/route_config.dart';
import '../../../../shared/extensions/add_product_type_parsing.dart';
import '../../../../shared/extensions/bottom_navigation_item_parsing.dart';
import '../../../../shared/extensions/router_parsing.dart';
import '../../../../shared/widgets/box_shadow/box_shadows.dart';
import '../../../product/data/models/product_model.dart';
import '../../../product/presentation/pages/add_product/add_product_page.dart';
import '../cubit/bottom_navigation/bottom_navigation_cubit.dart';
import '../widgets/bottom_navigation_item_widget.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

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
                          // context.goNamed(RouteConfig.scanProduct.name);

                          // DEV: FOR GO TO ADD PRODUCT PAGE
                          context.goNamed(
                            RouteConfig.addProduct.name,
                            extra: {
                              'params': const AddProductPageParams(
                                product: ProductModel(
                                  barcode: "1213432564",
                                ),
                                addProductType: AddProductType.submitNew,
                              ),
                            },
                          );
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
