import '../../../../core/usecases/usecase.dart';
import '../entities/ads_entity.dart';
import '../repositories/ads_repository.dart';

class GetAdsUseCase extends UseCase<List<AdsEntity>, NoParams> {
  final AdsRepository adsRepository;

  GetAdsUseCase({
    required this.adsRepository,
  });

  @override
  Future<List<AdsEntity>> call(NoParams params) async {
    return await adsRepository.getAds();
  }
}
