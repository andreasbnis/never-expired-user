import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../shared/configs/color_config.dart';
import '../../../../shared/configs/route_config.dart';
import '../../../../shared/configs/size_config.dart';
import '../../../../shared/configs/text_style_config.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/extensions/object_parsing.dart';
import '../../../../shared/extensions/router_parsing.dart';
import '../../../../shared/extensions/string_parsing.dart';
import '../../../../shared/widgets/app_bars/app_bar_widget.dart';
import '../../../../shared/widgets/loadings/list_loading_widget.dart';
import '../../../../shared/widgets/states/state_empty_widget.dart';
import '../../../../shared/widgets/states/state_error_widget.dart';
import '../../../product/data/models/location_model.dart';
import '../../../product/presentation/cubit/product_locations/product_locations_cubit.dart';
import 'edit_product_location_page.dart';

class ProductLocationSettingsPage extends StatefulWidget {
  const ProductLocationSettingsPage({super.key});

  @override
  State<ProductLocationSettingsPage> createState() =>
      _ProductLocationSettingsPageState();
}

class _ProductLocationSettingsPageState
    extends State<ProductLocationSettingsPage> {
  @override
  void initState() {
    super.initState();

    _init();
  }

  void _init() {
    final productLocationsState =
        BlocProvider.of<ProductLocationsCubit>(context).state;
    if (productLocationsState is! ProductLocationsLoaded) {
      // if state is not loaded, get product locations
      _onGetProductLocations();
    }
  }

  Future<void> _onGetProductLocations() async {
    BlocProvider.of<ProductLocationsCubit>(context).getLocations();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget.defaultAppBar(
        context: context,
        title: context.locale.productLocations,
        actions: [
          IconButton(
            onPressed: _onAddLocations,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: SizedBox(
        width: context.width,
        child: BlocBuilder<ProductLocationsCubit, ProductLocationsState>(
          builder: (context, state) {
            if (state is ProductLocationsLoaded) {
              if (state.locations.isEmpty) {
                return StateEmptyWidget(
                  buttonText: context.locale.addProductLocation,
                  onTapButton: _onAddLocations,
                );
              }

              return ListView.builder(
                itemCount: state.locations.length,
                itemBuilder: (context, index) {
                  final location = state.locations[index];

                  return InkWell(
                    onTap: () => _onLocation(location: location),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 16,
                      ),
                      margin: EdgeInsets.symmetric(
                        horizontal: SizeConfig.horizontalPadding,
                      ),
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: ColorConfig.divider,
                          ),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            (location.location ?? '').toCapitalize(),
                            style: TextStyleConfig.description2,
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          const Icon(
                            Icons.chevron_right_outlined,
                            color: ColorConfig.textGrey1,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            } else if (state is ProductLocationsError) {
              return StateErrorWidget(
                description: state.error.message,
              );
            }
            return ListLoadingWidget(
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.horizontalPadding,
              ),
            );
          },
        ),
      ),
    );
  }

  void _onAddLocations() {
    context.goNamed(RouteConfig.addProductLocation.name);
  }

  void _onLocation({
    required LocationModel location,
  }) {
    context.goNamed(
      RouteConfig.editProductLocation.name,
      extra: {
        'params': EditProductLocationPageParams(
          location: location,
        ),
      },
    );
  }
}
