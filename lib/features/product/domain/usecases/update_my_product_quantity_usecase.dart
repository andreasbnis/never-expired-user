import '../../../../core/usecases/usecase.dart';
import '../../data/models/product_model.dart';
import '../../data/models/stock_allocation.dart';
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
      reason: params.reason,
    );
  }
}

class UpdateMyProductQuantityUseCaseParams {
  final ProductModel product;
  final int newQuantity;
  final StockReason? reason;

  UpdateMyProductQuantityUseCaseParams({
    required this.product,
    required this.newQuantity,
    this.reason,
  });
}
