import 'package:expiring_products_user/shared/extensions/context_parsing.dart';
import 'package:flutter/material.dart';

class SubmitNewProductPageParams {
  final String? barcode;

  const SubmitNewProductPageParams({
    required this.barcode,
  });
}

class SubmitNewProductPage extends StatelessWidget {
  final SubmitNewProductPageParams? params;

  const SubmitNewProductPage({
    super.key,
    required this.params,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          context.locale.addNewProduct,
        ),
      ),
      body: Center(
        child: Text('Submit New Product Page'),
      ),
    );
  }
}
