import '../../../../core/usecases/usecase.dart';
import '../../data/models/location_model.dart';
import '../repositories/location_repository.dart';

class AddLocationUseCase extends UseCase<void, AddLocationParams> {
  final LocationRepository locationRepository;

  AddLocationUseCase({
    required this.locationRepository,
  });

  @override
  Future<void> call(AddLocationParams params) async {
    return await locationRepository.addLocation(
      location: params.location,
    );
  }
}

class AddLocationParams {
  final LocationModel location;

  AddLocationParams({
    required this.location,
  });
}
