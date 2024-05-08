import 'package:flutter/material.dart';

import '../../data/models/product_model.dart';

class AddProductPageParams {
  final ProductModel? product;

  const AddProductPageParams({
    required this.product,
  });
}

class AddProductPage extends StatelessWidget {
  final AddProductPageParams? params;

  const AddProductPage({
    super.key,
    required this.params,
  });

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('Add Product Page'),
      ),
    );
  }
}
