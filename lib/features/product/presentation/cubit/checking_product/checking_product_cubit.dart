import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/product_model.dart';
import '../../../domain/usecases/get_global_products_usecase.dart';
import '../../../domain/usecases/get_my_products_usecase.dart';

part 'checking_product_state.dart';

class CheckingProductCubit extends Cubit<CheckingProductState> {
  final GetMyProductsUseCase getMyProductsUseCase;
  final GetGlobalProductsUseCase getGlobalProductsUseCase;

  CheckingProductCubit({
    required this.getMyProductsUseCase,
    required this.getGlobalProductsUseCase,
  }) : super(CheckingProductLoading());

  Future<void> onCheckingProduct(String barcode) async {
    try {
      emit(CheckingProductLoading());

      // checking on my products
      ProductModel? myProduct;
      final myProducts = await getMyProductsUseCase.call(
        GetMyProductsParams(
          limit: 1,
          barcode: barcode,
        ),
      );
      if (myProducts.isNotEmpty) {
        myProduct = myProducts.first; // TODO: Handle multiple my products
      }

      // if my product is null, checking on global products
      ProductModel? globalProduct;
      if (myProduct == null) {
        final globalProducts = await getGlobalProductsUseCase.call(
          GetGlobalProductsParams(
            limit: 1,
            barcode: barcode,
          ),
        );

        if (globalProducts.isNotEmpty) {
          globalProduct =
              globalProducts.first; // TODO: Handle multiple global products
        }
      }

      emit(CheckingProductLoaded(
        myProduct: myProduct,
        globalProduct: globalProduct,
      ));
    } catch (error) {
      emit(CheckingProductError(error: error));
    }
  }
}

const mockGlobalProduct = ProductModel(
  id: '123423',
  name: 'Product 1',
  barcode: '1234567890',
  description: 'Description Product 1',
  frontImageUrl: 'https://via.placeholder.com/150',
  backImageUrl: 'https://via.placeholder.com/150',
);
