import '../../../../core/usecases/usecase.dart';
import '../../data/models/location_model.dart';
import '../repositories/location_repository.dart';

class GetLocationsUseCase extends UseCase<List<LocationModel>, NoParams> {
  final LocationRepository locationRepository;

  GetLocationsUseCase({
    required this.locationRepository,
  });

  @override
  Future<List<LocationModel>> call(NoParams params) async {
    return await locationRepository.getLocations();
  }
}
