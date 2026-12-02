import 'package:collection/collection.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../shared/extensions/product_sort_parsing.dart';
import '../../../../product/data/models/product_model.dart';
import '../../../../product/data/models/stock_allocation.dart';
import '../../../../product/domain/usecases/delete_my_product_usecase.dart';
import '../../../../product/domain/usecases/get_my_products_usecase.dart';
import '../../../../product/domain/usecases/update_my_product_quantity_usecase.dart';

part 'search_products_state.dart';

class SearchProductsCubit extends Cubit<SearchProductsState> {
  final GetMyProductsUseCase getMyProductsUseCase;
  final UpdateMyProductQuantityUseCase updateMyProductQuantityUseCase;
  final DeleteMyProductUseCase deleteMyProductUseCase;

  SearchProductsCubit({
    required this.getMyProductsUseCase,
    required this.updateMyProductQuantityUseCase,
    required this.deleteMyProductUseCase,
  }) : super(SearchProductsInitial());

  int limit = 15;

  Future<void> init({
    String? categoryId,
    String? locationId,
    ProductSort? sort,
    String? searchText,
  }) async {
    try {
      if (state is SearchProductsLoading) {
        return;
      }

      if (searchText == null) {
        // set state to initial
        emit(SearchProductsInitial());

        return;
      }

      emit(SearchProductsLoading());

      final products = await getMyProductsUseCase(
        GetMyProductsParams(
          limit: limit,
          startFromId: null,
          categoryId: categoryId,
          locationId: locationId,
          sort: sort,
          name: searchText,
        ),
      );

      emit(SearchProductsLoaded(
        products: products,
        limit: limit,
        lastProductId: products.isEmpty ? null : products.last.id,
        categoryId: categoryId,
        locationId: locationId,
        sort: sort,
      ));
    } catch (error) {
      emit(SearchProductsError(error: error));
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

  void setState(SearchProductsState state) {
    emit(state);
  }

  Future<void> updateQuantity({
    required ProductModel product,
    required int newQuantity,
    StockReason? reason,
  }) async {
    try {
      List<ProductModel> newProducts = [];
      if (newQuantity < 1) {
        // delete product on API
        await deleteMyProductUseCase.call(
          DeleteMyProductUseCaseParams(product: product),
        );

        if (state is! SearchProductsLoaded) {
          return;
        }

        // delete product on list
        final products = (state as SearchProductsLoaded).products;

        // get current product
        final currentProduct = products.firstWhereOrNull((element) {
          return element.id == product.id;
        });
        if (currentProduct != null) {
          newProducts = List<ProductModel>.from(products);

          // delete product
          newProducts.removeWhere((element) {
            return element.id == product.id;
          });
        }
      } else {
        // update quantity on API
        await updateMyProductQuantityUseCase.call(
          UpdateMyProductQuantityUseCaseParams(
            product: product,
            newQuantity: newQuantity,
            reason: reason,
          ),
        );

        if (state is! SearchProductsLoaded) {
          return;
        }

        // update quantity on list
        final products = (state as SearchProductsLoaded).products;

        // get current product
        final currentProduct = products.firstWhereOrNull((element) {
          return element.id == product.id;
        });
        if (currentProduct != null) {
          // get index of current product
          final currentProductIndex = products.indexWhere((element) {
            return element.id == product.id;
          });

          newProducts = List<ProductModel>.from(products);

          // update quantity
          newProducts[currentProductIndex] = currentProduct.copyWith(
            quantity: newQuantity.toDouble(),
          );
        }
      }

      // update state
      emit((state as SearchProductsLoaded).copyWith(
        products: newProducts,
        lastProductId: newProducts.isEmpty ? null : newProducts.last.id,
      ));
    } catch (_) {
      rethrow;
    }
  }
}
