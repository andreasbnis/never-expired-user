import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../shared/extensions/product_sort_parsing.dart';
import '../../../../product/data/models/category_model.dart';
import '../../../../product/data/models/location_model.dart';

part 'search_products_filter_state.dart';

class SearchProductsFilterCubit extends Cubit<SearchProductsFilterState> {
  SearchProductsFilterCubit() : super(const SearchProductsFilterState());

  void setCategory(CategoryModel? category) {
    emit(SearchProductsFilterState(
      selectedCategory: category,
      selectedLocation: state.selectedLocation,
      searchText: state.searchText,
      productSort: state.productSort,
    ));
  }

  void setLocation(LocationModel? location) {
    emit(SearchProductsFilterState(
      selectedCategory: state.selectedCategory,
      selectedLocation: location,
      searchText: state.searchText,
      productSort: state.productSort,
    ));
  }

  void setSearchText(String? searchText) {
    emit(SearchProductsFilterState(
      selectedCategory: state.selectedCategory,
      selectedLocation: state.selectedLocation,
      searchText: searchText,
      productSort: state.productSort,
    ));
  }

  void setProductSort(ProductSort? productSort) {
    emit(SearchProductsFilterState(
      selectedCategory: state.selectedCategory,
      selectedLocation: state.selectedLocation,
      searchText: state.searchText,
      productSort: productSort,
    ));
  }

  void reset() {
    emit(const SearchProductsFilterState());
  }
}
