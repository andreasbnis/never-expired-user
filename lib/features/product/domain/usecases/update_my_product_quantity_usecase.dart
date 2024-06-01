import '../../../../core/usecases/usecase.dart';
import '../../data/models/product_model.dart';
import '../repositories/product_repository.dart';

class UpdateMyProductQuantityUseCase
    extends UseCase<void, UpdateMyProductQuantityUseCaseParams> {
  final ProductRepository productRepository;

  UpdateMyProductQuantityUseCase({
    required this.productRepository,
  });

  @override
  Future<void> call(UpdateMyProductQuantityUseCaseParams params) {
    return productRepository.updateMyProductQuantity(
      product: params.product,
      newQuantity: params.newQuantity,
    );
  }
}

class UpdateMyProductQuantityUseCaseParams {
  final ProductModel product;
  final int newQuantity;

  UpdateMyProductQuantityUseCaseParams({
    required this.product,
    required this.newQuantity,
  });
}
