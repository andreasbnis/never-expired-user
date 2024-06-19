import 'package:flutter/material.dart';

import '../../../../shared/configs/color_config.dart';
import '../../../../shared/configs/size_config.dart';
import '../../../../shared/configs/text_style_config.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/extensions/submit_product_status_parsing.dart';
import '../../../../shared/widgets/app_bars/app_bar_widget.dart';
import '../../../../shared/widgets/images/network_image_widget.dart';
import '../../data/models/product_model.dart';
import '../widgets/item_detail.dart';
import '../widgets/product_detail_widget.dart';

class NewProductDetailsPageParams {
  final ProductModel? product;

  const NewProductDetailsPageParams({
    required this.product,
  });
}

class NewProductDetailsPage extends StatefulWidget {
  final NewProductDetailsPageParams? params;

  const NewProductDetailsPage({
    super.key,
    required this.params,
  });

  @override
  State<NewProductDetailsPage> createState() => _NewProductDetailsPageState();
}

class _NewProductDetailsPageState extends State<NewProductDetailsPage> {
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
    final status = SubmitProductStatusParsing.parse(
      widget.params?.product?.submitStatus,
    );

    return Scaffold(
      appBar: AppBarWidget.defaultAppBar(
        context: context,
        title: context.locale.productDetails,
        // actions: [
        //   if (status == SubmitProductStatus.pending) ...[
        //     // if the product is pending, then add the delete button
        //     GestureDetector(
        //       onTap: _onDeleteNewProduct,
        //       child: const Icon(
        //         Icons.delete_outline,
        //         color: ColorConfig.redError,
        //       ),
        //     ),
        //   ],
        // ],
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
              if (widget.params?.product != null) ...[
                const SizedBox(
                  height: 16,
                ),
                ProductDetailWidget(
                  product: widget.params!.product!,
                  isGlobalProduct: false,
                ),
              ],
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.horizontalPadding,
                ),
                child: ProductItemDetailWidget(
                  title: context.locale.status,
                  valueWidget: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 4,
                      horizontal: 6,
                    ),
                    decoration: BoxDecoration(
                      color: status.backgroundColor,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      status.status,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyleConfig.title3.copyWith(
                        color: status.textColor,
                      ),
                    ),
                  ),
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

  // void _onDeleteNewProduct() async {
  //   try {
  //     // show confirmation dialog
  //     final isConfirm = await context.showDialog(
  //       child: ConfirmationDialogWidget(
  //         title:
  //             '${context.locale.areYouSureWantDelete(context.locale.product)}?',
  //         description: "${context.locale.afterDeletingThis}.",
  //         onClose: () {
  //           Navigator.of(context).pop(false);
  //         },
  //         onConfirm: () {
  //           Navigator.of(context).pop(true);
  //         },
  //       ),
  //     );

  //     if (!isConfirm) {
  //       return;
  //     }

  //     sl<ToastInfo>().showToast(
  //       type: ToastType.success,
  //       message: context.locale.successDelete(context.locale.product),
  //     );

  //     // close this page
  //     Navigator.of(context).pop();

  //     // get history
  //     BlocProvider.of<SubmittedNewProductsCubit>(context)
  //         .getSubmittedNewProductsList(
  //       limit: 100, // TODO: Customize the limit
  //     );
  //   } catch (error) {
  //     context.showDialog(
  //       child: ErrorDialogWidget(
  //         title: context.locale.failedDelete(context.locale.product),
  //         description: error.message,
  //       ),
  //     );
  //   }
  // }
}
