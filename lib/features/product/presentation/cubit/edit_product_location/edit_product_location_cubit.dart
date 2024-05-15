import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/edit_location_usecase.dart';

part 'edit_product_location_state.dart';

class EditProductLocationCubit extends Cubit<EditProductLocationState> {
  final EditLocationUseCase editLocationUseCase;

  EditProductLocationCubit({
    required this.editLocationUseCase,
  }) : super(EditProductLocationInitial());

  Future<void> editLocation({
    required String? id,
    required String name,
  }) async {
    try {
      emit(EditProductLocationLoading());

      await editLocationUseCase.call(EditLocationParams(
        id: id,
        name: name,
      ));

      emit(EditProductLocationLoaded());
    } catch (error) {
      emit(EditProductLocationError(error: error));

      rethrow;
    }
  }
}
