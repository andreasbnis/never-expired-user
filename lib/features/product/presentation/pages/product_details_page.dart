import 'package:flutter/material.dart';

import '../../data/models/product_model.dart';

class ProductDetailsPageParams {
  final ProductModel? product;

  const ProductDetailsPageParams({
    required this.product,
  });
}

class ProductDetailsPage extends StatelessWidget {
  final ProductDetailsPageParams? params;

  const ProductDetailsPage({
    super.key,
    required this.params,
  });

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('Product Details Page'),
      ),
    );
  }
}
