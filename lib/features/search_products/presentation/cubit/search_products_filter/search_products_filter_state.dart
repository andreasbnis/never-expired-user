part of 'search_products_filter_cubit.dart';

class SearchProductsFilterState extends Equatable {
  final CategoryModel? selectedCategory;
  final LocationModel? selectedLocation;
  final String? searchText;
  final ProductSort? productSort;

  const SearchProductsFilterState({
    this.selectedCategory,
    this.selectedLocation,
    this.searchText,
    this.productSort,
  });

  @override
  List<Object?> get props => [
        selectedCategory,
        selectedLocation,
        searchText,
        productSort,
      ];
}
