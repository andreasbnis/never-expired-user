import '../../../../core/usecases/usecase.dart';
import '../../data/models/user_model.dart';
import '../repositories/user_repository.dart';

class GetProfileUseCase extends UseCase<UserModel, NoParams> {
  final UserRepository userRepository;

  GetProfileUseCase({
    required this.userRepository,
  });

  @override
  Future<UserModel> call(NoParams params) async {
    return await userRepository.getProfile();
  }
}
