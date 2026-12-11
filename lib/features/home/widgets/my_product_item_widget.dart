import 'package:flutter/material.dart';

import '../../../../shared/configs/color_config.dart';
import '../../../../shared/configs/text_style_config.dart';
import '../../../../shared/widgets/images/network_image_widget.dart';
import '../../../shared/extensions/context_parsing.dart';
import '../../../shared/extensions/product_quantity_parsing.dart';
import '../../../shared/extensions/string_parsing.dart';
import '../../../shared/extensions/timestamp_parsing.dart';
import '../../product/data/models/product_model.dart';
import 'edit_product_quantity_widget.dart';
import 'product_quantity_button_widget.dart';

class MyProductItemWidget extends StatefulWidget {
  final ProductModel product;
  final bool? isHideEditQuantityButton;
  final Function() onTap;

  const MyProductItemWidget({
    super.key,
    required this.product,
    this.isHideEditQuantityButton = false,
    required this.onTap,
  });

  @override
  State<MyProductItemWidget> createState() => _MyProductItemWidgetState();
}

class _MyProductItemWidgetState extends State<MyProductItemWidget> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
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
              imageUrl:
                  widget.product.frontImageUrl ?? widget.product.backImageUrl,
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
                      widget.product.name?.toCapitalizes() ?? "",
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
                          if (widget.product.isRecalled)
                            const TextSpan(
                              text: 'RECALL · ',
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                color: Color(0xFFB3261E),
                              ),
                            ),
                          if (widget.product.batchCode != null) ...[
                            TextSpan(
                              text: "${widget.product.batchCode} · ",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: ColorConfig.main,
                              ),
                            ),
                          ],
                          TextSpan(
                            text: widget.product.barcode ?? "",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (widget.product.weightPerUnit != null) ...[
                            TextSpan(
                              text:
                                  " - ${widget.product.weightPerUnit ?? ""} ${widget.product.unit ?? ""}",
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
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "${context.locale.expirationDate}:",
                                style: TextStyleConfig.description4.copyWith(
                                  color: ColorConfig.black2,
                                ),
                              ),
                              Text(
                                "${widget.product.expiryDate?.toDateApi}",
                                style: TextStyleConfig.description4.copyWith(
                                  color: ColorConfig.black2,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        if (widget.isHideEditQuantityButton == true) ...[
                          ConstrainedBox(
                            constraints: BoxConstraints(
                              maxWidth: context.width * 0.3,
                            ),
                            child: Text(
                              "${widget.product.quantity ?? 0.0}"
                                  .split('.')
                                  .first,
                              style: TextStyleConfig.title3,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ] else ...[
                          InkWell(
                            onTap: _onChangeQuantity,
                            child: Material(
                              color: Colors.white,
                              child: Row(
                                children: [
                                  const ProductQuantityButtonWidget(
                                    action: ProductQuantityAction.remove,
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  ConstrainedBox(
                                    constraints: BoxConstraints(
                                      maxWidth: context.width * 0.11,
                                    ),
                                    child: Text(
                                      "${widget.product.quantity ?? 0.0}"
                                          .split('.')
                                          .first,
                                      style: TextStyleConfig.title3,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  const ProductQuantityButtonWidget(
                                    action: ProductQuantityAction.add,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ],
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

  void _onChangeQuantity() async {
    // show bottom sheet
    await context.showDialog(
      child: SizedBox(
        height: context.height * 0.4,
        child: EditProductQuantityWidget(
          product: widget.product,
        ),
      ),
    );
  }
}
