part of 'product_category_cubit.dart';

sealed class ProductCategoryState extends Equatable {
  const ProductCategoryState();

  @override
  List<Object?> get props => [];
}

class ProductCategoryInitial extends ProductCategoryState {}

class ProductCategoryLoading extends ProductCategoryState {}

class ProductCategoryLoaded extends ProductCategoryState {
  final List<CategoryModel> categories;

  const ProductCategoryLoaded({
    required this.categories,
  });

  @override
  List<Object?> get props => [categories];
}

class ProductCategoryError extends ProductCategoryState {
  final Object error;

  const ProductCategoryError({
    required this.error,
  });

  @override
  List<Object?> get props => [error];
}
