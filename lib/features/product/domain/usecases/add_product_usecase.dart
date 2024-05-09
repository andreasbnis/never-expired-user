import '../../../../core/usecases/usecase.dart';
import '../../data/models/product_model.dart';
import '../repositories/product_repository.dart';

class AddProductUseCase extends UseCase<void, AddProductParams> {
  final ProductRepository productRepository;

  AddProductUseCase({
    required this.productRepository,
  });

  @override
  Future<void> call(AddProductParams params) async {
    return await productRepository.addProduct(
      product: params.product,
    );
  }
}

class AddProductParams {
  final ProductModel product;

  AddProductParams({
    required this.product,
  });
}
