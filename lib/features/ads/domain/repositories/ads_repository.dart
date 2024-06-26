import '../entities/ads_entity.dart';

abstract class AdsRepository {
  Future<List<AdsEntity>> getAds();
}
