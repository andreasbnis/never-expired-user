import '../../../../core/errors/exception.dart';
import '../../../../core/networks/network_info.dart';
import '../../domain/repositories/location_repository.dart';
import '../datasources/location_remote_datasource.dart';
import '../models/location_model.dart';

class LocationRepositoryImpl implements LocationRepository {
  final NetworkInfo networkInfo;
  final LocationRemoteDataSource locationRemoteDataSource;

  LocationRepositoryImpl({
    required this.locationRemoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<List<LocationModel>> getLocations() async {
    if (await networkInfo.isConnected) {
      try {
        final result = await locationRemoteDataSource.getLocations();

        return result;
      } catch (error) {
        throw ServerException(
          code: error,
        );
      }
    } else {
      throw const NetworkException();
    }
  }

  @override
  Future<void> addLocation({
    required LocationModel location,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        await locationRemoteDataSource.addLocation(
          location: location,
        );
      } catch (error) {
        throw ServerException(
          code: error,
        );
      }
    } else {
      throw const NetworkException();
    }
  }

  @override
  Future<void> editLocation({
    required String? id,
    required String name,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        await locationRemoteDataSource.editLocation(
          id: id,
          name: name,
        );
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
