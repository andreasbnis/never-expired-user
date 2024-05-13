import 'package:flutter/material.dart';

import 'context_parsing.dart';

enum ProductPhotoDirection {
  front,
  back,
}

extension ProductPhotoDirectionParsing on ProductPhotoDirection {
  String title(BuildContext context) {
    switch (this) {
      case ProductPhotoDirection.front:
        return context.locale.frontPhoto;
      case ProductPhotoDirection.back:
        return context.locale.backPhoto;
    }
  }
}
