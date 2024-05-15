part of 'edit_product_location_cubit.dart';

sealed class EditProductLocationState extends Equatable {
  const EditProductLocationState();

  @override
  List<Object?> get props => [];
}

class EditProductLocationInitial extends EditProductLocationState {}

class EditProductLocationLoading extends EditProductLocationState {}

class EditProductLocationLoaded extends EditProductLocationState {}

class EditProductLocationError extends EditProductLocationState {
  final Object error;

  const EditProductLocationError({
    required this.error,
  });

  @override
  List<Object?> get props => [error];
}
