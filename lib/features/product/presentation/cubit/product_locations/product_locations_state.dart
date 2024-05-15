part of 'product_locations_cubit.dart';

sealed class ProductLocationsState extends Equatable {
  const ProductLocationsState();

  @override
  List<Object?> get props => [];
}

class ProductLocationsInitial extends ProductLocationsState {}

class ProductLocationsLoading extends ProductLocationsState {}

class ProductLocationsLoaded extends ProductLocationsState {
  final List<LocationModel> locations;

  const ProductLocationsLoaded({
    required this.locations,
  });

  @override
  List<Object?> get props => [locations];
}

class ProductLocationsError extends ProductLocationsState {
  final Object error;

  const ProductLocationsError({
    required this.error,
  });

  @override
  List<Object?> get props => [error];
}
