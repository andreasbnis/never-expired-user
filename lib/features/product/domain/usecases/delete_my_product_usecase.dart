import '../../../../core/usecases/usecase.dart';
import '../../data/models/product_model.dart';
import '../repositories/product_repository.dart';

class DeleteMyProductUseCase
    extends UseCase<void, DeleteMyProductUseCaseParams> {
  final ProductRepository productRepository;

  DeleteMyProductUseCase({
    required this.productRepository,
  });

  @override
  Future<void> call(DeleteMyProductUseCaseParams params) {
    return productRepository.deleteMyProduct(
      product: params.product,
    );
  }
}

class DeleteMyProductUseCaseParams {
  final ProductModel product;

  DeleteMyProductUseCaseParams({
    required this.product,
  });
}
