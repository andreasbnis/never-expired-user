import '../../../../core/usecases/usecase.dart';
import '../repositories/location_repository.dart';

class EditLocationUseCase extends UseCase<void, EditLocationParams> {
  final LocationRepository locationRepository;

  EditLocationUseCase({
    required this.locationRepository,
  });

  @override
  Future<void> call(EditLocationParams params) {
    return locationRepository.editLocation(
      id: params.id,
      name: params.name,
    );
  }
}

class EditLocationParams {
  final String? id;
  final String name;

  EditLocationParams({
    required this.id,
    required this.name,
  });
}
