import '../../../../core/usecases/usecase.dart';
import '../../data/models/product_model.dart';
import '../repositories/product_repository.dart';

class GetGlobalProductsUseCase
    extends UseCase<List<ProductModel>, GetGlobalProductsParams> {
  final ProductRepository productRepository;

  GetGlobalProductsUseCase({
    required this.productRepository,
  });

  @override
  Future<List<ProductModel>> call(GetGlobalProductsParams params) async {
    return await productRepository.getGlobalProducts(
      limit: params.limit,
      startFromId: params.startFromId,
      barcode: params.barcode,
    );
  }
}

class GetGlobalProductsParams {
  final int limit;
  final String? startFromId;
  final String? barcode;

  GetGlobalProductsParams({
    required this.limit,
    this.startFromId,
    this.barcode,
  });
}
