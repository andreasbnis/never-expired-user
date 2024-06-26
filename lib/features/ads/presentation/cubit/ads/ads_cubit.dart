import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/usecases/usecase.dart';
import '../../../domain/entities/ads_entity.dart';
import '../../../domain/usecases/get_ads_usecase.dart';

part 'ads_state.dart';

class AdsCubit extends Cubit<AdsState> {
  final GetAdsUseCase getAdsUseCase;

  AdsCubit({
    required this.getAdsUseCase,
  }) : super(AdsInitial());

  Future<void> getAds() async {
    try {
      emit(AdsLoading());

      final ads = await getAdsUseCase(NoParams());

      emit(AdsLoaded(ads: ads));
    } catch (error) {
      emit(AdsError(error: error));
    }
  }
}
