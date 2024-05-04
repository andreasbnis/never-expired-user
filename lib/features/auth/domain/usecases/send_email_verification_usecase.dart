import '../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

class SendEmailVerificationUseCase extends UseCase<void, NoParams> {
  final AuthRepository authRepository;

  SendEmailVerificationUseCase({
    required this.authRepository,
  });

  @override
  Future<void> call(NoParams params) async {
    return await authRepository.sendEmailVerification();
  }
}
