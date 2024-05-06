import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/product_model.dart';

part 'checking_product_state.dart';

class CheckingProductCubit extends Cubit<CheckingProductState> {
  CheckingProductCubit() : super(CheckingProductLoading());

  Future<void> onCheckingProduct(String barcode) async {
    try {
      emit(CheckingProductLoading());

      // TODO: implement checking product
      // final product = await getProduct(barcode);

      await Future.delayed(const Duration(seconds: 2));

      emit(const CheckingProductLoaded(product: null));
    } catch (error) {
      emit(CheckingProductError(error: error));
    }
  }
}
