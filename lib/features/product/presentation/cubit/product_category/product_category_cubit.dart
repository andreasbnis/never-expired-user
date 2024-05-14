import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/usecases/usecase.dart';
import '../../../data/models/category_model.dart';
import '../../../domain/usecases/get_categories_usecase.dart';

part 'product_category_state.dart';

class ProductCategoryCubit extends Cubit<ProductCategoryState> {
  final GetCategoriesUseCase getCategoriesUseCase;

  ProductCategoryCubit({
    required this.getCategoriesUseCase,
  }) : super(ProductCategoryInitial());

  Future<void> getCategories() async {
    try {
      emit(ProductCategoryLoading());

      final categories = await getCategoriesUseCase(NoParams());

      emit(ProductCategoryLoaded(categories: categories));
    } catch (error) {
      emit(ProductCategoryError(error: error));
    }
  }
}
