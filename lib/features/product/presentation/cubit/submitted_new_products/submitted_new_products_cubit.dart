import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/product_model.dart';
import '../../../domain/usecases/get_submitted_new_product_usecase.dart';

part 'submitted_new_products_state.dart';

class SubmittedNewProductsCubit extends Cubit<SubmittedNewProductsState> {
  final GetSubmittedNewProductsUseCase getSubmittedNewProductsUseCase;

  SubmittedNewProductsCubit({
    required this.getSubmittedNewProductsUseCase,
  }) : super(SubmittedNewProductsInitial());

  Future<void> getSubmittedNewProductsList({
    required int limit,
    String? startFromId,
    String? status,
  }) async {
    try {
      emit(SubmittedNewProductsLoading());

      final result = await getSubmittedNewProductsUseCase(
        GetSubmittedNewProductsParams(
          limit: limit,
          startFromId: startFromId,
          status: status,
        ),
      );

      emit(SubmittedNewProductsLoaded(
        products: result,
      ));
    } catch (error) {
      emit(SubmittedNewProductsError(error: error));
    }
  }

  Future<void> reloadGetSubmittedNewProductsList({
    required int limit,
    String? startFromId,
    String? status,
  }) async {
    try {
      if (state is SubmittedNewProductsLoading) {
        // if last state is loading, then return
        return;
      }

      if (state is! SubmittedNewProductsLoaded) {
        // if last state is not loaded, then emit loading
        emit(SubmittedNewProductsLoading());
      }

      final result = await getSubmittedNewProductsUseCase(
        GetSubmittedNewProductsParams(
          limit: limit,
          startFromId: startFromId,
          status: status,
        ),
      );

      emit(SubmittedNewProductsLoaded(
        products: result,
      ));
    } catch (error) {
      emit(SubmittedNewProductsError(error: error));
    }
  }
}
