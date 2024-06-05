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
      sl<FirebaseAnalyticsObserverInfo>().analyticsObserver,
    ],
    routes: [
      RouteConfig.splash.router(),
      RouteConfig.onboarding.router(),
      RouteConfig.signUp.router(
        routes: [
          RouteConfig.privacyPolicySignUp.router(),
          RouteConfig.signIn.router(
            routes: [
              RouteConfig.resetPassword.router(),
              RouteConfig.privacyPolicySignIn.router(),
            ],
          ),
        ],
      ),
      RouteConfig.main.router(
        routes: [
          RouteConfig.productDetails.router(),
          RouteConfig.searchProduct.router(
            routes: [
              RouteConfig.searchProductDetails.router(),
            ],
          ),
          RouteConfig.newProductDetails.router(),
          RouteConfig.scanProduct.router(),
          RouteConfig.addProduct.router(),
          RouteConfig.notificationSettings.router(),
          RouteConfig.displaySettings.router(),
          RouteConfig.privacyPolicySetting.router(),
          RouteConfig.productLocationSetting.router(
            routes: [
              RouteConfig.editProductLocation.router(),
              RouteConfig.addProductLocation.router(),
            ],
          ),
        ],
      ),
    ],
  );
}
