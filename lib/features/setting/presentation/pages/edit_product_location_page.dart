import 'package:flutter/material.dart';

import '../../../product/data/models/location_model.dart';

class EditProductLocationPageParams {
  final LocationModel? location;

  EditProductLocationPageParams({
    this.location,
  });
}

class EditProductLocationPage extends StatefulWidget {
  final EditProductLocationPageParams? params;

  const EditProductLocationPage({
    super.key,
    this.params,
  });

  @override
  State<EditProductLocationPage> createState() =>
      _EditProductLocationPageState();
}

class _EditProductLocationPageState extends State<EditProductLocationPage> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('Edit Product Location Page'),
      ),
    );
  }
}
