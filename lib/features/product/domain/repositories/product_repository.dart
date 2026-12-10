import '../../../../core/space/space_service.dart';
import 'dart:io';

import '../../../../shared/extensions/product_sort_parsing.dart';
import '../../data/models/dashboard_summary.dart';
import '../../data/models/location_model.dart';
import '../../data/models/product_model.dart';
import '../../data/models/stock_allocation.dart';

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
    StockReason? reason,
  });
  Future<void> deleteMyProduct({
    required ProductModel product,
  });
  Future<List<ProductModel>> getActiveBatches({
    required String barcode,
  });
  Future<void> stockOut({
    required List<StockAllocation> allocations,
    required StockReason reason,
  });
  Future<DashboardSummary> getDashboard();
  Future<void> confirmFinal({
    required String batchId,
    required String answer,
    AppSpace space = AppSpace.pribadi,
  });
  Future<Map<AppSpace, List<ProductModel>>> getActiveBatchesAllSpaces();
  Future<List<StockMovementModel>> getMovements({int days = 90});
  Future<int> moveLocation({
    List<String>? batchIds,
    String? fromLocationId,
    required LocationModel to,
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
    Map<String, dynamic> extra = const {},
  });
  Future<List<ProductModel>> getSubmittedNewProducts({
    required int limit,
    String? startFromId,
    String? status,
  });
}
