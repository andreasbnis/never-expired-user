import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/observers/logger.dart';
import '../models/notiification_model.dart';

abstract class NotificationRemoteDataSource {
  Future<List<NotificationModel>> getNotifications({
    required int limit,
    String? startFromId,
  });
}

class NotificationRemoteDataSourceImpl implements NotificationRemoteDataSource {
  final FirebaseFirestore firebaseFirestore;
  final FirebaseAuth firebaseAuth;

  NotificationRemoteDataSourceImpl({
    required this.firebaseFirestore,
    required this.firebaseAuth,
  });

  @override
  Future<List<NotificationModel>> getNotifications({
    required int limit,
    String? startFromId,
  }) async {
    try {
      Logger.info(
          "getNotifications params: limit $limit, startFromId $startFromId");

      final userCollection = firebaseFirestore.collection('users');
      final userDocument = userCollection.doc(firebaseAuth.currentUser?.uid);
      final notificationCollection = userDocument.collection('notifications');

      // QUERY START
      Query<Map<String, dynamic>> query = notificationCollection;

      // add limit
      query = query.limit(limit);

      // sort by created
      query = query.orderBy('created', descending: true);

      // if startFromId is not null, start after the document
      if (startFromId != null) {
        final startFromDocument =
            await notificationCollection.doc(startFromId).get();
        Logger.success('getNotifications startFromDocument $startFromDocument');

        query = query.startAfterDocument(startFromDocument);
      }

      Logger.info('getNotifications query $query');
      // QUERY END

      final notifications = await query.get();
      Logger.success("getNotifications notifications: $notifications");

      return notifications.docs.map((notification) {
        return NotificationModel.fromJson(
          notification.data(),
          id: notification.id,
        );
      }).toList();
    } catch (error) {
      Logger.error('getNotifications error: $error');

      rethrow;
    }
  }
}
