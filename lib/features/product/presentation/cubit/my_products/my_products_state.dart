part of 'my_products_cubit.dart';

sealed class MyProductsState extends Equatable {
  const MyProductsState();

  @override
  List<Object?> get props => [];
}

final class MyProductsInitial extends MyProductsState {}

final class MyProductsLoading extends MyProductsState {}

final class MyProductsLoaded extends MyProductsState {
  final List<ProductModel> products;
  final int limit;
  final String? lastProductId;
  final String? categoryId;
  final String? locationId;
  final ProductSort? sort;

  const MyProductsLoaded({
    required this.products,
    required this.limit,
    required this.lastProductId,
    this.categoryId,
    this.locationId,
    this.sort,
  });

  MyProductsLoaded copyWith({
    List<ProductModel>? products,
    int? limit,
    String? lastProductId,
    String? categoryId,
    String? locationId,
    ProductSort? sort,
  }) {
    return MyProductsLoaded(
      products: products ?? this.products,
      limit: limit ?? this.limit,
      lastProductId: lastProductId ?? this.lastProductId,
      categoryId: categoryId ?? this.categoryId,
      locationId: locationId ?? this.locationId,
      sort: sort ?? this.sort,
    );
  }

  @override
  List<Object?> get props => [
        products,
        limit,
        lastProductId,
        categoryId,
        locationId,
        sort,
      ];
}

final class MyProductsError extends MyProductsState {
  final Object error;

  const MyProductsError({
    required this.error,
  });

  @override
  List<Object?> get props => [error];
}
