import 'package:flutter/material.dart';

import '../../../../shared/configs/color_config.dart';
import '../../../../shared/configs/size_config.dart';
import '../../../../shared/configs/text_style_config.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/widgets/app_bars/app_bar_widget.dart';
import '../../../../shared/widgets/images/network_image_widget.dart';
import '../../data/models/product_model.dart';
import '../widgets/item_detail.dart';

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
      appBar: AppBarWidget.withBackButton(
        context: context,
        title: context.locale.productDetails,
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
              const SizedBox(
                height: 16,
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.horizontalPadding,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.params?.product?.name ?? "",
                      style: TextStyleConfig.title4,
                    ),
                    if (widget.params?.product?.description != null &&
                        widget.params!.product!.description!.isNotEmpty) ...[
                      const SizedBox(
                        height: 5,
                      ),
                      Text(
                        widget.params?.product?.description ?? "",
                        style: TextStyleConfig.description4.copyWith(
                          color: ColorConfig.black3,
                        ),
                      ),
                    ],
                    const SizedBox(
                      height: 15,
                    ),
                    ProductItemDetailWidget(
                      title: context.locale.barcodeNumber,
                      value: widget.params?.product?.barcode,
                    ),
                    ProductItemDetailWidget(
                      title: context.locale.category,
                      value: widget.params?.product?.category?.category,
                    ),
                    ProductItemDetailWidget(
                      title: context.locale.weightPerItem,
                      value: widget.params?.product?.weightPerUnit,
                    ),
                  ],
                ),
              ),
            ],
            SizedBox(
              height: SizeConfig.bottomPadding,
            ),
          ],
        ),
      ),
    );
  }
}
