import 'package:firebase_analytics/firebase_analytics.dart';

abstract class FirebaseAnalyticsObserverInfo {
  FirebaseAnalyticsObserver get analyticsObserver;
  void createLogEvent({
    required String name,
    required Map<String, dynamic> parameters,
  });
}

class FirebaseAnalyticsObserverInfoImpl
    implements FirebaseAnalyticsObserverInfo {
  final FirebaseAnalytics analytics;

  const FirebaseAnalyticsObserverInfoImpl({
    required this.analytics,
  });

  @override
  FirebaseAnalyticsObserver get analyticsObserver {
    return FirebaseAnalyticsObserver(analytics: analytics);
  }

  @override
  void createLogEvent({
    required String name,
    required Map<String, dynamic> parameters,
  }) {
    analytics.logEvent(
      name: name,
      parameters: parameters,
    );
  }
}
