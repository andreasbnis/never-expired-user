abstract class AuthRepository {
  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  });
  Future<void> sendEmailVerification();
  Future<void> signIn({
    required String email,
    required String password,
  });
  Future<bool> checkSignInStatus();
  Future<void> signOut();
}
