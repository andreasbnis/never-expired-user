import 'package:expiring_products_user/shared/extensions/context_parsing.dart';
import 'package:flutter/material.dart';

enum ProductSort {
  nameAsc,
  nameDesc,
  quantityAsc,
  quantityDesc,
  latestUpdated,
  expiryDateAsc,
  expiryDateDesc,
}

extension ProductSortParsing on ProductSort {
  String title(BuildContext context) {
    switch (this) {
      case ProductSort.nameAsc:
        return '${context.locale.name} (A-Z)';
      case ProductSort.nameDesc:
        return '${context.locale.name} (Z-A)';
      case ProductSort.quantityAsc:
        return '${context.locale.quantity} (0-9)';
      case ProductSort.quantityDesc:
        return '${context.locale.quantity} (9-0)';
      case ProductSort.latestUpdated:
        return context.locale.latestUpdated;
      case ProductSort.expiryDateAsc:
        return '${context.locale.expirationDate} (${context.locale.soonest})';
      case ProductSort.expiryDateDesc:
        return '${context.locale.expirationDate} (${context.locale.oldest})';
    }
  }
}
