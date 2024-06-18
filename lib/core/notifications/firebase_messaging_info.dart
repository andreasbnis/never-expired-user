import 'package:firebase_messaging/firebase_messaging.dart';

import '../errors/error_code.dart';
import '../errors/exception.dart';
import '../observers/logger.dart';
import 'local_notification_info.dart';

abstract class FirebaseMessagingInfo {
  Future<void> init();
  Future<void> subscribeToTopic({
    required String topic,
  });
  Future<void> unSubscribeFromTopic({
    required String topic,
  });
  Future<void> changeTopic({
    required String oldTopic,
    required String newTopic,
  });
  Future<String> getToken();
  Future<void> deleteToken();
}

class FirebaseMessagingInfoImpl implements FirebaseMessagingInfo {
  final FirebaseMessaging firebaseMessaging;
  final LocalNotificationInfo localNotificationInfo;

  const FirebaseMessagingInfoImpl({
    required this.firebaseMessaging,
    required this.localNotificationInfo,
  });

  @override
  Future<void> init() async {
    try {
      Logger.info("---- Initializing Firebase Messaging ----");

      // request permission
      await requestPermission();

      // set foreground notification presentation options
      await setForegroundNotificationPresentationOptions();

      // set background message handler
      FirebaseMessaging.onBackgroundMessage(_backgroundMessageHandler);

      // set foreground message handler
      FirebaseMessaging.onMessage.listen(_foregroundMessageHandler);

      // set terminated app handler
      FirebaseMessaging.onMessageOpenedApp.listen(_clickMessageHandler);

      // set message opened app handler
      FirebaseMessaging.onMessageOpenedApp.listen(_clickMessageHandler);

      // subscribe to topics
      final List<String> topics = [
        'all',
        'user',
      ];
      await Future.wait(
        topics.map((topic) {
          return subscribeToTopic(
            topic: topic,
          );
        }),
      );

      // TODO: Save subscription status to local storage

      Logger.success("---- Initialized Firebase Messaging ----");
    } catch (_) {
      rethrow;
    }
  }

  @override
  Future<void> subscribeToTopic({
    required String topic,
  }) async {
    try {
      Logger.info("subscribeToTopic params: topic $topic");
      await firebaseMessaging.subscribeToTopic(topic);

      Logger.success("subscribeToTopic");
    } catch (error) {
      Logger.error('subscribeToTopic error $error');

      rethrow;
    }
  }

  @override
  Future<void> changeTopic({
    required String oldTopic,
    required String newTopic,
  }) async {
    try {
      Logger.info("changeTopic params: oldTopic $oldTopic, newTopic $newTopic");

      // unsubscribe from old topic
      await unSubscribeFromTopic(topic: oldTopic);

      // subscribe to new topic
      await subscribeToTopic(topic: newTopic);

      Logger.success("changeTopic");
    } catch (error) {
      Logger.error('changeTopic error $error');

      rethrow;
    }
  }

  @override
  Future<String> getToken() async {
    try {
      Logger.info("getToken");

      final String? token = await firebaseMessaging.getToken();
      Logger.success("getToken token $token");
      if (token == null) {
        throw 'token-not-found';
      }

      return token;
    } catch (error) {
      Logger.error('getToken error $error');

      rethrow;
    }
  }

  @override
  Future<void> deleteToken() async {
    try {
      Logger.info("deleteToken");

      await firebaseMessaging.deleteToken();

      Logger.success("deleteToken");
    } catch (error) {
      Logger.error('deleteToken error $error');

      rethrow;
    }
  }

  @override
  Future<void> unSubscribeFromTopic({
    required String topic,
  }) async {
    try {
      Logger.info("unSubscribeFromTopic params: topic $topic");

      await firebaseMessaging.unsubscribeFromTopic(topic);

      Logger.success("unSubscribeFromTopic");
    } catch (error) {
      Logger.error('unSubscribeFromTopic error $error');

      rethrow;
    }
  }

  Future<void> requestPermission() async {
    try {
      Logger.info("requestPermission");
      final NotificationSettings result =
          await firebaseMessaging.requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );
      Logger.success("requestPermission result $result");

      if (result.authorizationStatus == AuthorizationStatus.denied) {
        throw const PermissionException(
          code: ErrorCode.notificationPermission,
        );
      } else if (result.authorizationStatus ==
          AuthorizationStatus.notDetermined) {
        throw const PermissionException(
          code: ErrorCode.notificationPermission,
        );
      }
    } on PermissionException catch (error) {
      throw PermissionException(
        code: error,
      );
    } catch (error) {
      Logger.error('requestPermission error $error');

      rethrow;
    }
  }

  Future<void> setForegroundNotificationPresentationOptions() async {
    try {
      Logger.info("setForegroundNotificationPresentationOptions");
      await firebaseMessaging.setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );

      Logger.success("setForegroundNotificationPresentationOptions");
    } catch (error) {
      Logger.error('setForegroundNotificationPresentationOptions error $error');

      rethrow;
    }
  }

  Future<void> _foregroundMessageHandler(RemoteMessage message) async {
    try {
      Logger.info('_foregroundMessageHandler message ${message.messageId}');

      // show local notification
      await localNotificationInfo.show(message: message);

      Logger.success('_foregroundMessageHandler');
    } catch (error) {
      Logger.error('_foregroundMessageHandler error $error');

      rethrow;
    }
  }

  Future<void> _clickMessageHandler(RemoteMessage message) async {
    Logger.info('_clickMessageHandler message ${message.messageId}');
  }
}

@pragma('vm:entry-point')
Future<void> _backgroundMessageHandler(RemoteMessage message) async {
  // If you're going to use other Firebase services in the background, such as Firestore,
  // make sure you call `initializeApp` before using other Firebase services.
  // await Firebase.initializeApp();
  Logger.info('_backgroundMessageHandler message ${message.messageId}');
}
