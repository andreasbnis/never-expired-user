import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/errors/error_code.dart';
import '../../../../core/observers/logger.dart';
import '../models/user_model.dart';

abstract class UserRemoteDataSource {
  Future<UserModel> getProfile();
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firebaseFirestore;

  UserRemoteDataSourceImpl({
    required this.firebaseAuth,
    required this.firebaseFirestore,
  });

  @override
  Future<UserModel> getProfile() async {
    try {
      Logger.info("getProfile");

      final userCollection = firebaseFirestore.collection('users');
      final userDocument = userCollection.doc(firebaseAuth.currentUser?.uid);
      final user = await userDocument.get();
      Logger.success("getProfile user: $user");

      if (user.data() == null) {
        throw Exception(ErrorCode.userNotFound);
      }

      return UserModel.fromJson(
        user.data()!,
        id: user.id,
      );
    } catch (error) {
      Logger.error('getProfile error: $error');

      rethrow;
    }
  }
}
