import '../../data/models/location_model.dart';

abstract class LocationRepository {
  Future<List<LocationModel>> getLocations();
  Future<void> addLocation({
    required LocationModel location,
  });
  Future<void> editLocation({
    required String? id,
    required String name,
  });
}
