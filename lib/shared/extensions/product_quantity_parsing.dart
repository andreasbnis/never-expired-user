import 'package:flutter/material.dart';

import '../configs/color_config.dart';

enum ProductQuantityAction {
  add,
  remove,
}

extension ProductQuantityActionParsing on ProductQuantityAction {
  Color get backgroundColor {
    switch (this) {
      case ProductQuantityAction.add:
        return ColorConfig.greenSuccess;
      case ProductQuantityAction.remove:
        return ColorConfig.redError;
    }
  }

  IconData get iconData {
    switch (this) {
      case ProductQuantityAction.add:
        return Icons.add;
      case ProductQuantityAction.remove:
        return Icons.remove;
    }
  }
}
