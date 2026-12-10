import 'dart:io';

import '../../../../core/usecases/usecase.dart';
import '../../data/models/product_model.dart';
import '../repositories/product_repository.dart';

class SubmitNewProductUseCase extends UseCase<void, SubmitNewProductParams> {
  final ProductRepository productRepository;

  SubmitNewProductUseCase({
    required this.productRepository,
  });

  @override
  Future<void> call(SubmitNewProductParams params) async {
    return await productRepository.submitNewProduct(
      product: params.product,
      backImage: params.backImage,
      frontImage: params.frontImage,
      extra: params.extra,
    );
  }
}

class SubmitNewProductParams {
  final ProductModel product;
  final File? backImage;
  final File? frontImage;
  final Map<String, dynamic> extra;

  SubmitNewProductParams({
    required this.product,
    required this.backImage,
    required this.frontImage,
    this.extra = const {},
  });
}
