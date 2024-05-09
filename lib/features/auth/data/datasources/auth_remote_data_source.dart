import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/observers/logger.dart';

abstract class AuthRemoteDataSource {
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

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firebaseFirestore;

  AuthRemoteDataSourceImpl({
    required this.firebaseAuth,
    required this.firebaseFirestore,
  });

  @override
  Future<bool> checkSignInStatus() async {
    try {
      Logger.info("checkSignInStatus");

      final user = firebaseAuth.currentUser;

      Logger.success("checkSignInStatus user: $user");

      if (user == null) {
        return false;
      }

      // check on firestore
      final userDocument =
          await firebaseFirestore.collection('users').doc(user.uid).get();
      Logger.success("checkSignInStatus userDocument: $userDocument");
      if (!userDocument.exists) {
        // sign out
        await signOut();

        return false;
      }

      return true;
    } catch (error) {
      Logger.error('checkSignInStatus error: $error');

      rethrow;
    }
  }

  @override
  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      Logger.info(
          'signUp params: name $name, email $email, password $password');

      // create user
      final result = await firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      Logger.success('signUp result: $result');

      final user = result.user!;

      // update user profile
      await user.updateDisplayName(name);

      // save user data
      await firebaseFirestore.collection('users').doc(user.uid).set({
        'name': name,
        'email': email,
      });

      if (!user.emailVerified) {
        // send email verification
        await sendEmailVerification();

        // sign out
        await signOut();
      }
    } catch (error) {
      Logger.error('signUp error: $error');

      rethrow;
    }
  }

  @override
  Future<void> sendEmailVerification() async {
    try {
      Logger.info('sendEmailVerification');

      final user = firebaseAuth.currentUser;

      if (user == null) {
        throw Exception('User not found');
      }

      await user.sendEmailVerification();

      Logger.success('sendEmailVerification success');
    } catch (error) {
      Logger.error('sendEmailVerification error: $error');

      rethrow;
    }
  }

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

      // check email verification
      if (!result.user!.emailVerified) {
        // sign out
        await signOut();

        throw Exception('Email not verified');
      }

      Logger.success('signIn result: $result');
    } catch (error) {
      Logger.error('signIn error: $error');

      rethrow;
    }
  }

  @override
  Future<void> resetPassword({
    required String email,
  }) async {
    try {
      Logger.info('resetPassword params: email $email');

      // send password reset email
      await firebaseAuth.sendPasswordResetEmail(
        email: email,
      );

      Logger.success('resetPassword success');
    } catch (error) {
      Logger.error('resetPassword error: $error');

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
