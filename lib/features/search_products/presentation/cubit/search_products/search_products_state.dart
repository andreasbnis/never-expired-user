part of 'search_products_cubit.dart';

sealed class SearchProductsState extends Equatable {
  const SearchProductsState();

  @override
  List<Object?> get props => [];
}

final class SearchProductsInitial extends SearchProductsState {}

final class SearchProductsLoading extends SearchProductsState {}

final class SearchProductsLoaded extends SearchProductsState {
  final List<ProductModel> products;
  final int limit;
  final String? lastProductId;
  final String? categoryId;
  final String? locationId;
  final ProductSort? sort;

  const SearchProductsLoaded({
    required this.products,
    required this.limit,
    required this.lastProductId,
    this.categoryId,
    this.locationId,
    this.sort,
  });

  SearchProductsLoaded copyWith({
    List<ProductModel>? products,
    int? limit,
    String? lastProductId,
    String? categoryId,
    String? locationId,
    ProductSort? sort,
  }) {
    return SearchProductsLoaded(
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

final class SearchProductsError extends SearchProductsState {
  final Object error;

  const SearchProductsError({
    required this.error,
  });

  @override
  List<Object?> get props => [error];
}
