import '../../../../core/space/space_service.dart';
import 'dart:io';

import '../../../../core/errors/exception.dart';
import '../../../../core/networks/network_info.dart';
import '../../../../shared/extensions/product_sort_parsing.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_remote_datasource.dart';
import '../models/dashboard_summary.dart';
import '../models/location_model.dart';
import '../models/product_model.dart';
import '../models/stock_allocation.dart';

class ProductRepositoryImpl implements ProductRepository {
  final NetworkInfo networkInfo;
  final ProductRemoteDataSource productRemoteDataSource;

  const ProductRepositoryImpl({
    required this.networkInfo,
    required this.productRemoteDataSource,
  });

  @override
  Future<List<ProductModel>> getMyProducts({
    required int limit,
    String? startFromId,
    String? barcode,
    String? name,
    String? categoryId,
    String? locationId,
    ProductSort? sort,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await productRemoteDataSource.getMyProducts(
          limit: limit,
          startFromId: startFromId,
          barcode: barcode,
          name: name,
          categoryId: categoryId,
          locationId: locationId,
          sort: sort,
        );

        return result;
      } catch (error) {
        throw ServerException(
          code: error,
        );
      }
    } else {
      throw const NetworkException();
    }
  }

  @override
  Future<void> updateMyProductQuantity({
    required ProductModel product,
    required int newQuantity,
    StockReason? reason,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        await productRemoteDataSource.updateMyProductQuantity(
          product: product,
          newQuantity: newQuantity,
          reason: reason,
        );
      } catch (error) {
        throw ServerException(
          code: error,
        );
      }
    } else {
      throw const NetworkException();
    }
  }

  @override
  Future<List<ProductModel>> getActiveBatches({
    required String barcode,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        return await productRemoteDataSource.getActiveBatches(
          barcode: barcode,
        );
      } catch (error) {
        throw ServerException(
          code: error,
        );
      }
    } else {
      throw const NetworkException();
    }
  }

  @override
  Future<void> stockOut({
    required List<StockAllocation> allocations,
    required StockReason reason,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        await productRemoteDataSource.stockOut(
          allocations: allocations,
          reason: reason,
        );
      } catch (error) {
        throw ServerException(
          code: error,
        );
      }
    } else {
      throw const NetworkException();
    }
  }

  @override
  Future<DashboardSummary> getDashboard() async {
    if (await networkInfo.isConnected) {
      try {
        return await productRemoteDataSource.getDashboard();
      } catch (error) {
        throw ServerException(
          code: error,
        );
      }
    } else {
      throw const NetworkException();
    }
  }

  @override
  Future<void> confirmFinal({
    required String batchId,
    required String answer,
    AppSpace space = AppSpace.pribadi,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        await productRemoteDataSource.confirmFinal(
          batchId: batchId,
          answer: answer,
          space: space,
        );
      } catch (error) {
        throw ServerException(
          code: error,
        );
      }
    } else {
      throw const NetworkException();
    }
  }

  @override
  Future<Map<AppSpace, List<ProductModel>>> getActiveBatchesAllSpaces() {
    return productRemoteDataSource.getActiveBatchesAllSpaces();
  }

  @override
  Future<List<StockMovementModel>> getMovements({int days = 90}) {
    return productRemoteDataSource.getMovements(days: days);
  }

  @override
  Future<int> moveLocation({
    List<String>? batchIds,
    String? fromLocationId,
    required LocationModel to,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        return await productRemoteDataSource.moveLocation(
          batchIds: batchIds,
          fromLocationId: fromLocationId,
          to: to,
        );
      } catch (error) {
        throw ServerException(
          code: error,
        );
      }
    } else {
      throw const NetworkException();
    }
  }

  @override
  Future<void> deleteMyProduct({
    required ProductModel product,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        await productRemoteDataSource.deleteMyProduct(
          product: product,
        );
      } catch (error) {
        throw ServerException(
          code: error,
        );
      }
    } else {
      throw const NetworkException();
    }
  }

  @override
  Future<List<ProductModel>> getGlobalProducts({
    required int limit,
    String? startFromId,
    String? barcode,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await productRemoteDataSource.getGlobalProducts(
          limit: limit,
          startFromId: startFromId,
          barcode: barcode,
        );

        return result;
      } catch (error) {
        throw ServerException(
          code: error,
        );
      }
    } else {
      throw const NetworkException();
    }
  }

  @override
  Future<void> addProduct({
    required ProductModel product,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        await productRemoteDataSource.addProduct(
          product: product,
        );
      } catch (error) {
        throw ServerException(
          code: error,
        );
      }
    } else {
      throw const NetworkException();
    }
  }

  @override
  Future<void> submitNewProduct({
    required ProductModel product,
    required File? frontImage,
    required File? backImage,
    Map<String, dynamic> extra = const {},
  }) async {
    if (await networkInfo.isConnected) {
      try {
        await productRemoteDataSource.submitNewProduct(
          product: product,
          frontImage: frontImage,
          backImage: backImage,
          extra: extra,
        );
      } catch (error) {
        throw ServerException(
          code: error,
        );
      }
    } else {
      throw const NetworkException();
    }
  }

  @override
  Future<List<ProductModel>> getSubmittedNewProducts({
    required int limit,
    String? startFromId,
    String? status,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await productRemoteDataSource.getSubmittedNewProducts(
          limit: limit,
          startFromId: startFromId,
          status: status,
        );

        return result;
      } catch (error) {
        throw ServerException(
          code: error,
        );
      }
    } else {
      throw const NetworkException();
    }
  }
}
