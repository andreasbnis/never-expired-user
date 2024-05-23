import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../shared/extensions/product_sort_parsing.dart';
import '../../../../product/data/models/category_model.dart';
import '../../../../product/data/models/location_model.dart';

part 'my_products_filter_state.dart';

class MyProductsFilterCubit extends Cubit<MyProductsFilterState> {
  MyProductsFilterCubit() : super(const MyProductsFilterState());
}
