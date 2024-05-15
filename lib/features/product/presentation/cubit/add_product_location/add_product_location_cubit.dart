import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/location_model.dart';
import '../../../domain/usecases/add_location_usecase.dart';

part 'add_product_location_state.dart';

class AddProductLocationCubit extends Cubit<AddProductLocationState> {
  final AddLocationUseCase addLocationUseCase;

  AddProductLocationCubit({
    required this.addLocationUseCase,
  }) : super(AddProductLocationInitial());

  Future<void> addLocation({
    required String location,
  }) async {
    try {
      emit(AddProductLocationLoading());

      await addLocationUseCase.call(AddLocationParams(
        location: LocationModel(
          location: location,
          created: Timestamp.now(),
          updated: Timestamp.now(),
        ),
      ));

      emit(AddProductLocationLoaded());
    } catch (error) {
      emit(AddProductLocationError(error: error));

      rethrow;
    }
  }
}
