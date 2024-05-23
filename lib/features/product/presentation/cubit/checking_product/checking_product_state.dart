part of 'checking_product_cubit.dart';

sealed class CheckingProductState extends Equatable {
  const CheckingProductState();

  @override
  List<Object?> get props => [];
}

final class CheckingProductLoading extends CheckingProductState {}

final class CheckingProductLoaded extends CheckingProductState {
  final List<ProductModel>? myProducts;
  final ProductModel? globalProduct;

  const CheckingProductLoaded({
    this.myProducts,
    this.globalProduct,
  });

  @override
  List<Object?> get props => [
        myProducts,
        globalProduct,
      ];
}

final class CheckingProductError extends CheckingProductState {
  final Object error;

  const CheckingProductError({
    required this.error,
  });

  @override
  List<Object?> get props => [error];
}
