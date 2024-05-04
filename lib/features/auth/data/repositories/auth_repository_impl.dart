import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/errors/exception.dart';
import '../../../../core/networks/network_info.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final NetworkInfo networkInfo;
  final AuthRemoteDataSource authRemoteDataSource;

  const AuthRepositoryImpl({
    required this.networkInfo,
    required this.authRemoteDataSource,
  });

  @override
  Future<bool> checkSignInStatus() async {
    if (await networkInfo.isConnected) {
      try {
        final result = await authRemoteDataSource.checkSignInStatus();

        return result;
      } on FirebaseAuthException catch (error) {
        throw AuthException(
          code: error.code,
          message: error.message,
        );
      } catch (error) {
        throw ServerException(
          code: error,
        );
      }
    } else {
      throw const NetworkException();
    }
  }

  @override
  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        await authRemoteDataSource.signUp(
          name: name,
          email: email,
          password: password,
        );
      } on FirebaseAuthException catch (error) {
        throw AuthException(
          code: error.code,
          message: error.message,
        );
      } catch (error) {
        throw ServerException(
          code: error,
        );
      }
    } else {
      throw const NetworkException();
    }
  }

  @override
  Future<void> sendEmailVerification() async {
    if (await networkInfo.isConnected) {
      try {
        await authRemoteDataSource.sendEmailVerification();
      } on FirebaseAuthException catch (error) {
        throw AuthException(
          code: error.code,
          message: error.message,
        );
      } catch (error) {
        throw ServerException(
          code: error,
        );
      }
    } else {
      throw const NetworkException();
    }
  }

  @override
  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        await authRemoteDataSource.signIn(
          email: email,
          password: password,
        );
      } on FirebaseAuthException catch (error) {
        throw AuthException(
          code: error.code,
          message: error.message,
        );
      } catch (error) {
        throw ServerException(
          code: error,
        );
      }
    } else {
      throw const NetworkException();
    }
  }

  @override
  Future<void> resetPassword({
    required String email,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        await authRemoteDataSource.resetPassword(
          email: email,
        );
      } on FirebaseAuthException catch (error) {
        throw AuthException(
          code: error.code,
          message: error.message,
        );
      } catch (error) {
        throw ServerException(
          code: error,
        );
      }
    } else {
      throw const NetworkException();
    }
  }

  @override
  Future<void> signOut() async {
    if (await networkInfo.isConnected) {
      try {
        await authRemoteDataSource.signOut();
      } on FirebaseAuthException catch (error) {
        throw AuthException(
          code: error.code,
          message: error.message,
        );
      } catch (error) {
        throw ServerException(
          code: error,
        );
      }
    } else {
      throw const NetworkException();
    }
  }
}
