abstract class AuthRepository {
  Future<bool> checkSignInStatus();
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
  Future<void> resetPassword({
    required String email,
  });
  Future<void> signOut();
}
