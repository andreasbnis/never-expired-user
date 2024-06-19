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
  final int limit;
  final String? lastProductId;

  const SubmittedNewProductsLoaded({
    required this.products,
    required this.limit,
    this.lastProductId,
  });

  @override
  List<Object?> get props => [
        products,
        limit,
        lastProductId,
      ];
}

class SubmittedNewProductsError extends SubmittedNewProductsState {
  final Object error;

  const SubmittedNewProductsError({
    required this.error,
  });

  @override
  List<Object?> get props => [error];
}
