import 'package:flutter/material.dart';

import '../../../../shared/configs/color_config.dart';
import '../../../../shared/configs/size_config.dart';
import '../../../../shared/configs/text_style_config.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/extensions/date_time_parsing.dart';
import '../../../../shared/extensions/product_quantity_parsing.dart';
import '../../../../shared/extensions/string_parsing.dart';
import '../../../home/widgets/edit_product_quantity_widget.dart';
import '../../../home/widgets/product_quantity_button_widget.dart';
import '../../data/models/product_model.dart';
import 'item_detail.dart';

class ProductDetailWidget extends StatefulWidget {
  final ProductModel product;
  final bool isGlobalProduct;

  const ProductDetailWidget({
    super.key,
    required this.product,
    required this.isGlobalProduct,
  });

  @override
  State<ProductDetailWidget> createState() => _ProductDetailWidgetState();
}

class _ProductDetailWidgetState extends State<ProductDetailWidget> {
  late ProductModel _product;

  @override
  void initState() {
    super.initState();

    _init();
  }

  void _init() {
    _product = widget.product;
  }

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
            _product.name?.toCapitalizes() ?? "",
            style: TextStyleConfig.title4,
          ),
          if (_product.description != null &&
              _product.description!.isNotEmpty) ...[
            const SizedBox(
              height: 5,
            ),
            Text(
              _product.description?.toCapitalize() ?? "",
              style: TextStyleConfig.description4.copyWith(
                color: ColorConfig.black3,
              ),
            ),
          ],
          const SizedBox(
            height: 15,
          ),
          if (_product.isRecalled)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFDECEC),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFFB3261E)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.locale.recallTitle,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      color: Color(0xFFB3261E),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${_product.recall?['reason'] ?? ''}\n'
                    '${context.locale.recallAdvice}',
                    style: const TextStyle(fontSize: 13),
                  ),
                  if ('${_product.recall?['source_url'] ?? ''}'.isNotEmpty)
                    Text(
                      '${context.locale.recallSource}: '
                      '${_product.recall?['source_url']}',
                      style: const TextStyle(
                          fontSize: 12, color: Colors.blueGrey),
                    ),
                ],
              ),
            ),
          ProductItemDetailWidget(
            title: context.locale.barcodeNumber,
            value: _product.barcode,
          ),
          ProductItemDetailWidget(
            title: context.locale.category,
            value: _product.category?.category,
          ),
          ProductItemDetailWidget(
            title: context.locale.weightPerItem,
            value: "${_product.weightPerUnit ?? "-"} ${_product.unit ?? ""}",
          ),
          if (widget.isGlobalProduct) ...[
            if (_product.batchCode != null) ...[
              ProductItemDetailWidget(
                title: context.locale.batchCode,
                value: _product.batchCode,
              ),
            ],
            ProductItemDetailWidget(
              title: context.locale.location,
              value: _product.location?.location,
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
                        "${_product.quantity ?? 0.0}".split('.').first,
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
    if (_product.expiryDate != null) {
      final date = _product.expiryDate!.toDate();

      return date.formatDate(
        locale: context.locale.localeName,
        isHideDayName: true,
      );
    }

    return null;
  }

  void _onChangeQuantity() async {
    // show bottom sheet
    final newQuantity = await context.showDialog<int?>(
      isDismissible: false,
      enableDrag: false,
      child: SizedBox(
        height: context.height * 0.4,
        child: EditProductQuantityWidget(
          product: _product,
        ),
      ),
    );

    if (newQuantity != null) {
      if (newQuantity < 1) {
        // close this page
        Navigator.of(context).pop();
      } else {
        // update quantity
        setState(() {
          _product = _product.copyWith(
            quantity: newQuantity.toDouble(),
          );
        });
      }
    }
  }
}
