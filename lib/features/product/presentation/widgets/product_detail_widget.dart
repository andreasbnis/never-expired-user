import 'package:flutter/material.dart';

import '../../../../shared/configs/color_config.dart';
import '../../../../shared/configs/size_config.dart';
import '../../../../shared/configs/text_style_config.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/extensions/date_time_parsing.dart';
import '../../../../shared/extensions/product_quantity_parsing.dart';
import '../../../home/widgets/product_quantity_button_widget.dart';
import '../../data/models/product_model.dart';
import 'item_detail.dart';

class ProductDetailWidget extends StatelessWidget {
  final ProductModel? product;

  const ProductDetailWidget({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.horizontalPadding,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            product?.name ?? "",
            style: TextStyleConfig.title4,
          ),
          if (product?.description != null &&
              product!.description!.isNotEmpty) ...[
            const SizedBox(
              height: 5,
            ),
            Text(
              product?.description ?? "",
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
            value: product?.barcode,
          ),
          ProductItemDetailWidget(
            title: context.locale.category,
            value: product?.category?.category,
          ),
          ProductItemDetailWidget(
            title: context.locale.weightPerItem,
            value: "${product?.weightPerUnit ?? "-"} ${product?.unit ?? ""}",
          ),
          if (product?.isGlobalProduct == true) ...[
            ProductItemDetailWidget(
              title: context.locale.location,
              value: product?.location?.location,
            ),
            ProductItemDetailWidget(
              title: context.locale.expirationDate,
              value: _expirationDate(context),
            ),
            ProductItemDetailWidget(
              title: context.locale.quantity,
              valueWidget: InkWell(
                onTap: _onChangeQuantity,
                child: Material(
                  color: Colors.white,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const ProductQuantityButtonWidget(
                        action: ProductQuantityAction.remove,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Text(
                        "${product?.quantity ?? 0.0}".split('.').first,
                        style: TextStyleConfig.title3,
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
            ),
          ],
        ],
      ),
    );
  }

  String? _expirationDate(BuildContext context) {
    if (product?.expiryDate != null) {
      final date = product!.expiryDate!.toDate();

      return date.formatDate(
        locale: context.locale.localeName,
        isHideDayName: true,
      );
    }

    return null;
  }

  void _onChangeQuantity() {
    // TODO: implement this
  }
}
