import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/usecases/usecase.dart';
import '../../../data/models/location_model.dart';
import '../../../domain/usecases/get_locations_usecase.dart';

part 'product_locations_state.dart';

class ProductLocationsCubit extends Cubit<ProductLocationsState> {
  final GetLocationsUseCase getLocationsUseCase;

  ProductLocationsCubit({
    required this.getLocationsUseCase,
  }) : super(ProductLocationsInitial());

  Future<void> getLocations() async {
    try {
      if (state is ProductLocationsLoading) {
        return;
      }

      emit(ProductLocationsLoading());

      final locations = await getLocationsUseCase.call(NoParams());

      emit(ProductLocationsLoaded(locations: locations));
    } catch (error) {
      emit(ProductLocationsError(error: error));

      rethrow;
    }
  }
}
