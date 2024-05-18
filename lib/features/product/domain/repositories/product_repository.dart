import 'dart:io';

import '../../data/models/product_model.dart';

abstract class ProductRepository {
  Future<List<ProductModel>> getMyProducts({
    required int limit,
    String? startFromId,
    String? barcode,
    String? name,
    String? categoryId,
    String? locationId,
  });
  Future<List<ProductModel>> getGlobalProducts({
    required int limit,
    String? startFromId,
    String? barcode,
  });
  Future<void> addProduct({
    required ProductModel product,
  });
  Future<void> submitNewProduct({
    required ProductModel product,
    required File? frontImage,
    required File? backImage,
  });
  Future<List<ProductModel>> getSubmittedNewProducts({
    required int limit,
    String? startFromId,
    String? status,
  });
}
