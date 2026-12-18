import '../../../../core/errors/error_code.dart';
import '../../../../core/security/device_session_service.dart';
import '../../../../service_locator.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:expiring_products_user/core/notifications/firebase_messaging_info.dart';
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
  final FirebaseMessagingInfo firebaseMessagingInfo;

  AuthRemoteDataSourceImpl({
    required this.firebaseAuth,
    required this.firebaseFirestore,
    required this.firebaseMessagingInfo,
  });

  @override
  Future<bool> checkSignInStatus() async {
    try {
      Logger.info("checkSignInStatus");

      // reload user
      await firebaseAuth.currentUser?.reload();

      // check current user
      final currentUser = firebaseAuth.currentUser;
      Logger.success("checkSignInStatus currentUser: $currentUser");
      if (currentUser == null) {
        return false;
      }

      // check on firestore
      final userCollection = firebaseFirestore.collection('users');
      final userDocument = userCollection.doc(currentUser.uid);
      final user = await userDocument.get();
      Logger.success("checkSignInStatus user: $user");
      if (!user.exists) {
        // sign out
        await signOut();

        return false;
      }

      // check user role on firestore
      final userRoles = user.data()?['roles'];
      Logger.success("signIn userRoles: $userRoles");

      if (userRoles == null || userRoles is! Map) {
        // if don't have role, sign out
        await signOut();

        throw Exception('User not authorized');
      }

      // pemisahan kewenangan: akun admin/super admin hanya untuk
      // panel admin web, tidak boleh dipakai di aplikasi pengguna.
      if (userRoles['admin'] == true || userRoles['super_admin'] == true) {
        // sesi lama akun admin: keluarkan tanpa galat, ke halaman awal
        await signOut();

        return false;
      }

      // check user role
      final isUser = userRoles['user'];
      if (isUser != true) {
        // if not user role, sign out
        await signOut();

        throw Exception('User not authorized');
      }

      // satu perangkat aktif per akun
      final session = sl<DeviceSessionService>();
      if (user.data()?['active_device'] == null) {
        // akun lama: perangkat ini menjadi perangkat aktif
        await userDocument.update({'active_device': session.activeDeviceJson});
      } else if (!session.isThisDevice(user.data())) {
        await signOut();

        throw Exception(DeviceSessionService.anotherDeviceMessage);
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
      Logger.info('signUp params: name $name, email $email');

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
        'name': name.toLowerCase(),
        'email': email,
        'roles': {
          'admin': false,
          'user': true,
        }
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
      Logger.info('signIn params: email $email');

      final result = await firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      Logger.success('signIn result: $result');

      // check user on firestore
      final userCollection = firebaseFirestore.collection('users');
      final userDocument = userCollection.doc(result.user?.uid);
      final user = await userDocument.get();
      Logger.success("signIn user: $user");

      if (!user.exists) {
        // sign out
        await signOut();

        throw Exception('User not found');
      }

      // check user role on firestore
      final userRoles = user.data()?['roles'];
      Logger.success("signIn userRoles: $userRoles");

      if (userRoles == null || userRoles is! Map) {
        // if don't have role, sign out
        await signOut();

        throw Exception('User not authorized');
      }

      // pemisahan kewenangan: akun admin/super admin hanya untuk
      // panel admin web, tidak boleh dipakai di aplikasi pengguna.
      if (userRoles['admin'] == true || userRoles['super_admin'] == true) {
        await signOut();

        throw Exception(ErrorCode.adminAccount);
      }

      // check user role
      final isUser = userRoles['user'];
      if (isUser != true) {
        // if not user role, sign out
        await signOut();

        throw Exception('User not authorized');
      }

      // check email verification
      if (!result.user!.emailVerified) {
        // sign out
        await signOut();

        throw Exception('Email not verified');
      }

      // save fcm token (gagal ambil token tidak boleh menggagalkan login;
      // token diperbarui lagi saat aplikasi dibuka berikutnya)
      String? fcmToken;
      try {
        fcmToken = await firebaseMessagingInfo.getToken();
      } catch (error) {
        Logger.error('signIn getToken error: $error');
      }
      await userDocument.update({
        'fcm_token': fcmToken,
        // login terbaru menjadi satu-satunya perangkat aktif
        'active_device': sl<DeviceSessionService>().activeDeviceJson,
      });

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

      // delete fcm token (boleh gagal, mis. layanan Google Play sedang
      // tidak tersedia; keluar dari akun harus tetap terjadi)
      try {
        await firebaseMessagingInfo.deleteToken();
      } catch (error) {
        Logger.error('signOut deleteToken error: $error');
      }

      // sign out
      await firebaseAuth.signOut();

      Logger.success("signOut success");
    } catch (error) {
      Logger.error('signOut error: $error');

      rethrow;
    }
  }
}
