part of 'add_product_location_cubit.dart';

sealed class AddProductLocationState extends Equatable {
  const AddProductLocationState();

  @override
  List<Object?> get props => [];
}

class AddProductLocationInitial extends AddProductLocationState {}

class AddProductLocationLoading extends AddProductLocationState {}

class AddProductLocationLoaded extends AddProductLocationState {}

class AddProductLocationError extends AddProductLocationState {
  final Object error;

  const AddProductLocationError({
    required this.error,
  });

  @override
  List<Object?> get props => [error];
}
