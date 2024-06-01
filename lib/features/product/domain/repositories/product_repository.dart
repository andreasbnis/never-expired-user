import 'dart:io';

import '../../../../shared/extensions/product_sort_parsing.dart';
import '../../data/models/product_model.dart';

abstract class ProductRepository {
  Future<List<ProductModel>> getMyProducts({
    required int limit,
    String? startFromId,
    String? barcode,
    String? name,
    String? categoryId,
    String? locationId,
    ProductSort? sort,
  });
  Future<void> updateMyProductQuantity({
    required ProductModel product,
    required int newQuantity,
  });
  Future<void> deleteMyProduct({
    required ProductModel product,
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
