import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/product_model.dart';

part 'checking_product_state.dart';

class CheckingProductCubit extends Cubit<CheckingProductState> {
  CheckingProductCubit() : super(CheckingProductLoading());

  Future<void> onCheckingProduct(String barcode) async {
    try {
      emit(CheckingProductLoading());

      // TODO: checking on my products

      // TODO: if my product is null, checking on global products

      await Future.delayed(const Duration(seconds: 2));

      emit(const CheckingProductLoaded(
        myProduct: null,
        globalProduct: null,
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
