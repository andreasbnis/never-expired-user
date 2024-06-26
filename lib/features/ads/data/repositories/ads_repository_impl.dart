import '../../../../core/errors/exception.dart';
import '../../../../core/networks/network_info.dart';
import '../../domain/entities/ads_entity.dart';
import '../../domain/repositories/ads_repository.dart';
import '../datasources/ads_remote_datasource.dart';

class AdsRepositoryImpl implements AdsRepository {
  final NetworkInfo networkInfo;
  final AdsRemoteDataSource adsRemoteDataSource;

  AdsRepositoryImpl({
    required this.networkInfo,
    required this.adsRemoteDataSource,
  });

  @override
  Future<List<AdsEntity>> getAds() async {
    if (await networkInfo.isConnected) {
      try {
        return await adsRemoteDataSource.getAds();
      } catch (error) {
        throw ServerException(
          code: error,
        );
      }
    } else {
      throw const NetworkException();
    }
  }
}
