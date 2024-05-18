import '../../../../core/usecases/usecase.dart';
import '../../data/models/product_model.dart';
import '../repositories/product_repository.dart';

class GetSubmittedNewProductsUseCase
    extends UseCase<List<ProductModel>, GetSubmittedNewProductsParams> {
  final ProductRepository productRepository;

  GetSubmittedNewProductsUseCase({
    required this.productRepository,
  });

  @override
  Future<List<ProductModel>> call(GetSubmittedNewProductsParams params) async {
    return await productRepository.getSubmittedNewProducts(
      limit: params.limit,
      startFromId: params.startFromId,
      status: params.status,
    );
  }
}

class GetSubmittedNewProductsParams {
  final int limit;
  final String? startFromId;
  final String? status;

  GetSubmittedNewProductsParams({
    required this.limit,
    this.startFromId,
    this.status,
  });
}
