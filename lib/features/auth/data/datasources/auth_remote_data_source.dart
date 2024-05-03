import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/observers/logger.dart';

abstract class AuthRemoteDataSource {
  Future<void> signIn({
    required String email,
    required String password,
  });
  Future<bool> checkSignInStatus();
  Future<void> signOut();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth firebaseAuth;

  AuthRemoteDataSourceImpl({
    required this.firebaseAuth,
  });

  @override
  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    try {
      Logger.info('signIn params: email $email, password $password');

      final result = await firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      Logger.success('signIn result: $result');
    } catch (error) {
      Logger.error('signIn error: $error');

      rethrow;
    }
  }

  @override
  Future<bool> checkSignInStatus() async {
    try {
      Logger.info("checkSignInStatus");

      final user = firebaseAuth.currentUser;

      Logger.success("checkSignInStatus user: $user");

      if (user == null) {
        return false;
      }

      return true;
    } catch (error) {
      Logger.error('checkSignInStatus error: $error');

      rethrow;
    }
  }

  @override
  Future<void> signOut() async {
    try {
      Logger.info("signOut");

      await firebaseAuth.signOut();

      Logger.success("signOut success");
    } catch (error) {
      Logger.error('signOut error: $error');

      rethrow;
    }
  }
}
