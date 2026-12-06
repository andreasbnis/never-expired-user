import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../shared/configs/color_config.dart';
import '../../../../shared/configs/route_config.dart';
import '../../../../shared/configs/size_config.dart';
import '../../../../shared/configs/text_style_config.dart';
import '../../../../shared/extensions/add_product_type_parsing.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/widgets/app_bars/app_bar_widget.dart';
import '../../../../shared/widgets/images/network_image_widget.dart';
import '../../data/models/product_model.dart';
import '../widgets/product_detail_widget.dart';
import 'add_product/add_product_page.dart';
import 'stock_out_page.dart';
import '../widgets/move_location.dart';
import '../../../../shared/widgets/buttons/normal_text_button_widget.dart';

class ProductDetailsPageParams {
  final ProductModel? product;

  const ProductDetailsPageParams({
    required this.product,
  });
}

class ProductDetailsPage extends StatefulWidget {
  final ProductDetailsPageParams? params;

  const ProductDetailsPage({
    super.key,
    required this.params,
  });

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  final _imagesController = PageController(
    initialPage: 0,
  );

  final List<String> _images = [];
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();

    _init();
  }

  void _init() {
    // add front image url
    if (widget.params?.product?.frontImageUrl != null) {
      _images.add(widget.params!.product!.frontImageUrl!);
    }

    // add back image url
    if (widget.params?.product?.backImageUrl != null) {
      _images.add(widget.params!.product!.backImageUrl!);
    }
  }

  @override
  void dispose() {
    super.dispose();

    _imagesController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget.defaultAppBar(
        context: context,
        title: context.locale.productDetails,
        actions: [
          // show add button
          IconButton(
            onPressed: _onAdd,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (_images.isNotEmpty) ...[
              SizedBox(
                height: context.width,
                child: Stack(
                  children: [
                    PageView(
                      controller: _imagesController,
                      physics: const BouncingScrollPhysics(),
                      onPageChanged: (page) {
                        // reload
                        setState(() {
                          _currentPage = page;
                        });
                      },
                      children: _images.map((image) {
                        return NetworkImageWidget(
                          imageUrl: image,
                          size: Size(
                            context.width,
                            context.width,
                          ),
                          fit: BoxFit.cover,
                        );
                      }).toList(),
                    ),
                    Positioned(
                      bottom: 13,
                      left: 22,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 3,
                          horizontal: 8,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          color: Colors.white,
                          border: Border.all(
                            color: ColorConfig.textGrey1,
                          ),
                        ),
                        child: Text(
                          "${_currentPage + 1}/${_images.length}",
                          style: TextStyleConfig.description5.copyWith(
                            color: ColorConfig.black2,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ] else ...[
              NetworkImageWidget(
                size: Size(
                  context.width,
                  context.width,
                ),
                fit: BoxFit.cover,
              ),
            ],
            if (widget.params?.product != null) ...[
              const SizedBox(
                height: 16,
              ),
              ProductDetailWidget(
                product: widget.params!.product!,
                isGlobalProduct: true,
              ),
              if (widget.params!.product!.barcode != null) ...[
                const SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: SizeConfig.horizontalPadding,
                  ),
                  child: NormalTextButtonWidget(
                    text: context.locale.stockOut,
                    onTap: _onStockOut,
                  ),
                ),
                if (widget.params!.product!.batchCode != null) ...[
                  const SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: SizeConfig.horizontalPadding,
                    ),
                    child: NormalTextButtonWidget(
                      text: context.locale.moveLocation,
                      textColor: ColorConfig.main,
                      backgroundColor: Colors.transparent,
                      borderColor: ColorConfig.main,
                      onTap: _onMoveLocation,
                    ),
                  ),
                ],
              ],
            ],
            SizedBox(
              height: SizeConfig.bottomPadding,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _onMoveLocation() async {
    final product = widget.params?.product;
    if (product?.id == null) return;
    final moved = await moveToLocation(
      context,
      batchIds: [product!.id!],
    );
    if (moved && mounted) {
      Navigator.of(context).maybePop();
    }
  }

  Future<void> _onStockOut() async {
    final product = widget.params?.product;
    if (product == null) {
      return;
    }

    final isDone = await Navigator.of(context).push<bool?>(
      MaterialPageRoute(
        builder: (context) => StockOutPage(product: product),
      ),
    );

    // stok sudah berubah: kembali ke beranda yang sudah dimuat ulang
    if (isDone == true && mounted) {
      Navigator.of(context).maybePop();
    }
  }

  void _onAdd() {
    context.goNamed(RouteConfig.addProduct.name, extra: {
      'params': AddProductPageParams(
        product: widget.params?.product,
        addProductType: AddProductType.add,
      ),
    });
  }
}
