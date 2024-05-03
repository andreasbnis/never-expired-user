import 'package:go_router/go_router.dart';

import '../../service_locator.dart';
import '../../shared/configs/route_config.dart';
import '../../shared/extensions/router_parsing.dart';
import '../observers/firebase_analytics_observer_info.dart';

class RouterInfo {
  static GoRouter router = GoRouter(
    initialLocation: RouteConfig.splash.path,
    debugLogDiagnostics: true,
    routerNeglect: true,
    observers: [
      sl<FirebaseAnalyticsObserverInfoImpl>().analyticsObserver,
    ],
    routes: [
      RouteConfig.splash.router(),
      RouteConfig.onboarding.router(),
      RouteConfig.signIn.router(
        routes: [
          RouteConfig.forgotPassword.router(),
          RouteConfig.privacyPolicySignIn.router(),
          RouteConfig.signUp.router(
            routes: [
              RouteConfig.privacyPolicySignUp.router(),
            ],
          ),
        ],
      ),
      RouteConfig.main.router(
        routes: [
          RouteConfig.searchProduct.router(
            routes: [
              RouteConfig.searchProductDetails.router(),
            ],
          ),
          RouteConfig.productDetails.router(),
          RouteConfig.scanProduct.router(
            routes: [
              RouteConfig.addProduct.router(),
              RouteConfig.addNewProduct.router(),
            ],
          ),
          RouteConfig.notificationSettings.router(),
          RouteConfig.displaySettings.router(),
          RouteConfig.privacyPolicySetting.router(),
        ],
      ),
    ],
  );
}
