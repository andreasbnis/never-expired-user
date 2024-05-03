import '../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

class SignInUseCase extends UseCase<void, SignInParams> {
  final AuthRepository authRepository;

  SignInUseCase({
    required this.authRepository,
  });

  @override
  Future<void> call(SignInParams params) async {
    return await authRepository.signIn(
      email: params.email,
      password: params.password,
    );
  }
}

class SignInParams {
  final String email;
  final String password;

  SignInParams({
    required this.email,
    required this.password,
  });
}
