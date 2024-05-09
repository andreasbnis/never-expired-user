import '../../../../core/usecases/usecase.dart';
import '../../data/models/product_model.dart';
import '../repositories/product_repository.dart';

class GetMyProductsUseCase
    extends UseCase<List<ProductModel>, GetMyProductsParams> {
  final ProductRepository productRepository;

  GetMyProductsUseCase({
    required this.productRepository,
  });

  @override
  Future<List<ProductModel>> call(GetMyProductsParams params) async {
    return await productRepository.getMyProducts(
      limit: params.limit,
      startFromId: params.startFromId,
      barcode: params.barcode,
      name: params.name,
      categoryId: params.categoryId,
      locationId: params.locationId,
    );
  }
}

class GetMyProductsParams {
  final int limit;
  final String? startFromId;
  final String? barcode;
  final String? name;
  final String? categoryId;
  final String? locationId;

  GetMyProductsParams({
    required this.limit,
    this.startFromId,
    this.barcode,
    this.name,
    this.categoryId,
    this.locationId,
  });
}
