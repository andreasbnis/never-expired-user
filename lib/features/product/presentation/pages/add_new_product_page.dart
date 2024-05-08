import 'package:flutter/material.dart';

class AddNewProductPageParams {
  final String? barcode;

  const AddNewProductPageParams({
    required this.barcode,
  });
}

class AddNewProductPage extends StatelessWidget {
  final AddNewProductPageParams? params;

  const AddNewProductPage({
    super.key,
    required this.params,
  });

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('Add New Product Page'),
      ),
    );
  }
}
