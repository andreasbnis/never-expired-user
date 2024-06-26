part of 'ads_cubit.dart';

sealed class AdsState extends Equatable {
  const AdsState();

  @override
  List<Object?> get props => [];
}

final class AdsInitial extends AdsState {}

final class AdsLoading extends AdsState {}

final class AdsLoaded extends AdsState {
  final List<AdsEntity> ads;

  const AdsLoaded({
    required this.ads,
  });

  @override
  List<Object?> get props => [ads];
}

final class AdsError extends AdsState {
  final Object error;

  const AdsError({
    required this.error,
  });

  @override
  List<Object?> get props => [error];
}
