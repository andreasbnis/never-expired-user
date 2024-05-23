import 'package:flutter/material.dart';

import '../../../shared/extensions/product_quantity_parsing.dart';

class ProductQuantityButtonWidget extends StatelessWidget {
  final ProductQuantityAction action;
  final Function()? onTap;

  const ProductQuantityButtonWidget({
    super.key,
    required this.action,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: action.backgroundColor,
      borderRadius: BorderRadius.circular(99),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(99),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
          ),
          child: Icon(
            action.iconData,
            color: Colors.white,
            size: 15,
          ),
        ),
      ),
    );
  }
}
