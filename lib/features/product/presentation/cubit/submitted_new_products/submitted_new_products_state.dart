part of 'submitted_new_products_cubit.dart';

sealed class SubmittedNewProductsState extends Equatable {
  const SubmittedNewProductsState();

  @override
  List<Object?> get props => [];
}

class SubmittedNewProductsInitial extends SubmittedNewProductsState {}

class SubmittedNewProductsLoading extends SubmittedNewProductsState {}

class SubmittedNewProductsLoaded extends SubmittedNewProductsState {
  final List<ProductModel> products;

  const SubmittedNewProductsLoaded({
    required this.products,
  });

  @override
  List<Object?> get props => [products];
}

class SubmittedNewProductsError extends SubmittedNewProductsState {
  final Object error;

  const SubmittedNewProductsError({
    required this.error,
  });

  @override
  List<Object?> get props => [error];
}
