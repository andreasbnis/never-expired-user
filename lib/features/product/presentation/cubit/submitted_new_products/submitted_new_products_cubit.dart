import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/product_model.dart';
import '../../../domain/usecases/get_submitted_new_product_usecase.dart';

part 'submitted_new_products_state.dart';

class SubmittedNewProductsCubit extends Cubit<SubmittedNewProductsState> {
  final GetSubmittedNewProductsUseCase getSubmittedNewProductsUseCase;

  SubmittedNewProductsCubit({
    required this.getSubmittedNewProductsUseCase,
  }) : super(SubmittedNewProductsInitial());

  int limit = 15;

  void init() {
    emit(SubmittedNewProductsInitial());
  }

  Future<void> getSubmittedNewProducts({
    String? startFromId,
    String? status,
  }) async {
    try {
      if (state is SubmittedNewProductsLoading) {
        // if last state is loading, then return
        return;
      }

      final products = await getSubmittedNewProductsUseCase(
        GetSubmittedNewProductsParams(
          limit: limit,
          startFromId: startFromId,
          status: status,
        ),
      );

      emit(SubmittedNewProductsLoaded(
        products: products,
        lastProductId: products.isEmpty ? null : products.last.id,
        limit: limit,
      ));
    } catch (error) {
      emit(SubmittedNewProductsError(
        error: error,
      ));
    }
  }

  Future<List<ProductModel>> loadMore({
    String? lastProductId,
  }) async {
    try {
      final products = await getSubmittedNewProductsUseCase(
        GetSubmittedNewProductsParams(
          limit: limit,
          startFromId: lastProductId,
        ),
      );

      return products;
    } catch (_) {
      rethrow;
    }
  }

  void setState(SubmittedNewProductsState state) {
    emit(state);
  }
}
