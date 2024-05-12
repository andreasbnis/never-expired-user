import 'package:flutter/material.dart';

import 'context_parsing.dart';

enum AddProductType {
  add, // add new product from global product
  submitNew, // submit new product
}

extension AddProductTypeParsing on AddProductType {
  String appbarTitle(BuildContext context) {
    switch (this) {
      case AddProductType.add:
        return context.locale.addProduct;
      case AddProductType.submitNew:
        return context.locale.addNewProduct;
    }
  }
}
