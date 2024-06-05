import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../shared/configs/color_config.dart';
import '../../../../shared/configs/route_config.dart';
import '../../../../shared/configs/text_style_config.dart';
import '../../../../shared/extensions/string_parsing.dart';
import '../../../../shared/extensions/submit_product_status_parsing.dart';
import '../../../../shared/widgets/images/network_image_widget.dart';
import '../../data/models/product_model.dart';
import '../pages/new_product_detail_page.dart';

class NewProductWidget extends StatelessWidget {
  final ProductModel product;

  const NewProductWidget({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    final status = SubmitProductStatusParsing.parse(
      product.submitStatus,
    );

    return InkWell(
      onTap: () => _onProductDetails(context),
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 10,
        ),
        color: Colors.white,
        child: Row(
          children: [
            NetworkImageWidget(
              size: const Size(70, 90),
              fit: BoxFit.cover,
              borderRadius: BorderRadius.circular(8),
              imageUrl: product.frontImageUrl ?? product.backImageUrl,
            ),
            const SizedBox(
              width: 10,
            ),
            Expanded(
              child: SizedBox(
                height: 90,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name?.toCapitalizes() ?? "",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyleConfig.title3.copyWith(
                        color: ColorConfig.black2,
                      ),
                    ),
                    const SizedBox(
                      height: 3,
                    ),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: product.barcode ?? "",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (product.weightPerUnit != null) ...[
                            TextSpan(
                              text:
                                  " - ${product.weightPerUnit ?? ""} ${product.unit ?? ""}",
                            )
                          ],
                        ],
                        style: TextStyleConfig.description4.copyWith(
                          color: ColorConfig.black3,
                        ),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    Container(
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
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  void _onProductDetails(BuildContext context) {
    // go to new product details
    context.goNamed(
      RouteConfig.newProductDetails.name,
      extra: {
        'params': NewProductDetailsPageParams(
          product: product,
        ),
      },
    );
  }
}
