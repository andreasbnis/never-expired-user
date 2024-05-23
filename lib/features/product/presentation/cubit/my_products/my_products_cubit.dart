import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../shared/extensions/product_sort_parsing.dart';
import '../../../data/models/product_model.dart';
import '../../../domain/usecases/get_my_products_usecase.dart';

part 'my_products_state.dart';

class MyProductsCubit extends Cubit<MyProductsState> {
  final GetMyProductsUseCase getMyProductsUseCase;

  MyProductsCubit({
    required this.getMyProductsUseCase,
  }) : super(MyProductsInitial());

  int limit = 15;

  Future<void> init({
    String? categoryId,
    String? locationId,
    ProductSort? sort,
  }) async {
    try {
      emit(MyProductsLoading());

      final products = await getMyProductsUseCase(
        GetMyProductsParams(
          limit: limit,
          startFromId: null,
          categoryId: categoryId,
          locationId: locationId,
          sort: sort,
        ),
      );

      emit(MyProductsLoaded(
        products: products,
        limit: limit,
        lastProductId: products.isEmpty ? null : products.last.id,
        categoryId: categoryId,
        locationId: locationId,
        sort: sort,
      ));
    } catch (error) {
      emit(MyProductsError(error: error));
    }
  }

  Future<List<ProductModel>> loadMore({
    String? lastProductId,
    String? categoryId,
    String? locationId,
    ProductSort? sort,
  }) async {
    try {
      final testimonials = await getMyProductsUseCase(
        GetMyProductsParams(
          limit: limit,
          startFromId: lastProductId,
          categoryId: categoryId,
          locationId: locationId,
          sort: sort,
        ),
      );

      return testimonials;
    } catch (_) {
      rethrow;
    }
  }

  void setState(MyProductsState state) {
    emit(state);
  }
}
