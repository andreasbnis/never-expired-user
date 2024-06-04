import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/pages/onboarding_page.dart';
import '../../features/auth/presentation/pages/reset_password_page.dart';
import '../../features/auth/presentation/pages/sign_in_page.dart';
import '../../features/auth/presentation/pages/sign_up_page.dart';
import '../../features/auth/presentation/pages/splash_page.dart';
import '../../features/main/presentation/pages/main_page.dart';
import '../../features/product/presentation/pages/add_product/add_product_page.dart';
import '../../features/product/presentation/pages/new_product_detail_page.dart';
import '../../features/product/presentation/pages/product_details_page.dart';
import '../../features/product/presentation/pages/scan_product_page.dart';
import '../../features/search_products/presentation/pages/search_product_page.dart';
import '../../features/setting/presentation/pages/add_product_location_page.dart';
import '../../features/setting/presentation/pages/display_settings_page.dart';
import '../../features/setting/presentation/pages/edit_product_location_page.dart';
import '../../features/setting/presentation/pages/notification_settings_page.dart';
import '../../features/setting/presentation/pages/product_location_settings_page.dart';
import '../../features/webview/presentation/pages/webview_page.dart';
import '../configs/route_config.dart';

extension RouterParsing on RouteConfig {
  String get name {
    switch (this) {
      case RouteConfig.splash:
        return 'SPLASH';
      case RouteConfig.onboarding:
        return 'ONBOARDING';
      case RouteConfig.signUp:
        return 'SIGN_UP';
      case RouteConfig.privacyPolicySignUp:
        return 'PRIVACY_POLICY_SIGN_UP';
      case RouteConfig.signIn:
        return 'SIGN_IN';
      case RouteConfig.privacyPolicySignIn:
        return 'PRIVACY_POLICY_SIGN_IN';
      case RouteConfig.resetPassword:
        return 'RESET_PASSWORD';
      case RouteConfig.main:
        return 'MAIN';
      case RouteConfig.searchProduct:
        return 'SEARCH_PRODUCT';
      case RouteConfig.searchProductDetails:
        return 'SEARCH_PRODUCT_DETAILS';
      case RouteConfig.productDetails:
        return 'PRODUCT_DETAILS';
      case RouteConfig.newProductDetails:
        return 'NEW_PRODUCT_DETAILS';
      case RouteConfig.scanProduct:
        return 'SCAN_PRODUCT';
      case RouteConfig.addProduct:
        return 'ADD_PRODUCT';
      case RouteConfig.notificationSettings:
        return 'NOTIFICATION_SETTINGS';
      case RouteConfig.displaySettings:
        return 'DISPLAY_SETTINGS';
      case RouteConfig.privacyPolicySetting:
        return 'PRIVACY_POLICY_SETTING';
      case RouteConfig.productLocationSetting:
        return 'PRODUCT_LOCATION_SETTING';
      case RouteConfig.editProductLocation:
        return 'EDIT_PRODUCT_LOCATION';
      case RouteConfig.addProductLocation:
        return 'ADD_PRODUCT_LOCATION';
    }
  }

  String get path {
    switch (this) {
      case RouteConfig.splash:
        return '/';
      case RouteConfig.onboarding:
        return '/onboarding';
      case RouteConfig.signUp:
        return '/sign-up';
      case RouteConfig.privacyPolicySignUp:
        return 'privacy-policy-sign-up';
      case RouteConfig.signIn:
        return 'sign-in';
      case RouteConfig.resetPassword:
        return 'reset-password';
      case RouteConfig.privacyPolicySignIn:
        return 'privacy-policy-sign-in';
      case RouteConfig.main:
        return '/main';
      case RouteConfig.searchProduct:
        return 'search-product';
      case RouteConfig.searchProductDetails:
        return 'search-product-details';
      case RouteConfig.productDetails:
        return 'product-details';
      case RouteConfig.newProductDetails:
        return 'new-product-details';
      case RouteConfig.scanProduct:
        return 'scan-product';
      case RouteConfig.addProduct:
        return 'add-product';
      case RouteConfig.notificationSettings:
        return 'notification-settings';
      case RouteConfig.displaySettings:
        return 'display-settings';
      case RouteConfig.privacyPolicySetting:
        return 'privacy-policy-setting';
      case RouteConfig.productLocationSetting:
        return 'product-location-setting';
      case RouteConfig.editProductLocation:
        return 'edit-product-location';
      case RouteConfig.addProductLocation:
        return 'add-product-location';
    }
  }

  Widget widget({
    Map? arguments,
  }) {
    switch (this) {
      case RouteConfig.splash:
        return const SplashPage();
      case RouteConfig.onboarding:
        return const OnboardingPage();
      case RouteConfig.signUp:
        return const SignUpPage();
      case RouteConfig.privacyPolicySignUp:
        WebviewPageParams? params;
        if (arguments?['params'] is WebviewPageParams?) {
          params = arguments?['params'] as WebviewPageParams?;
        }

        return WebviewPage(params: params);
      case RouteConfig.signIn:
        return const SignInPage();
      case RouteConfig.resetPassword:
        return const ResetPasswordPage();
      case RouteConfig.privacyPolicySignIn:
        WebviewPageParams? params;
        if (arguments?['params'] is WebviewPageParams?) {
          params = arguments?['params'] as WebviewPageParams?;
        }

        return WebviewPage(params: params);
      case RouteConfig.main:
        MainPageParams? params;
        if (arguments?['params'] is MainPageParams?) {
          params = arguments?['params'] as MainPageParams?;
        }

        return MainPage(
          params: params,
        );
      case RouteConfig.searchProduct:
        return const SearchProductPage();
      case RouteConfig.searchProductDetails:
        ProductDetailsPageParams? params;
        if (arguments?['params'] is ProductDetailsPageParams?) {
          params = arguments?['params'] as ProductDetailsPageParams?;
        }

        return ProductDetailsPage(
          params: params,
        );
      case RouteConfig.productDetails:
        ProductDetailsPageParams? params;
        if (arguments?['params'] is ProductDetailsPageParams?) {
          params = arguments?['params'] as ProductDetailsPageParams?;
        }

        return ProductDetailsPage(
          params: params,
        );
      case RouteConfig.newProductDetails:
        NewProductDetailsPageParams? params;
        if (arguments?['params'] is NewProductDetailsPageParams?) {
          params = arguments?['params'] as NewProductDetailsPageParams?;
        }

        return NewProductDetailsPage(
          params: params,
        );
      case RouteConfig.scanProduct:
        return const ScanProductPage();
      case RouteConfig.addProduct:
        AddProductPageParams? params;
        if (arguments?['params'] is AddProductPageParams?) {
          params = arguments?['params'] as AddProductPageParams?;
        }

        return AddProductPage(
          params: params,
        );
      case RouteConfig.notificationSettings:
        return const NotificationSettingsPage();
      case RouteConfig.displaySettings:
        return const DisplaySettingsPage();

      case RouteConfig.privacyPolicySetting:
        WebviewPageParams? params;
        if (arguments?['params'] is WebviewPageParams?) {
          params = arguments?['params'] as WebviewPageParams?;
        }

        return WebviewPage(params: params);
      case RouteConfig.productLocationSetting:
        return const ProductLocationSettingsPage();
      case RouteConfig.editProductLocation:
        EditProductLocationPageParams? params;
        if (arguments?['params'] is EditProductLocationPageParams) {
          params = arguments?['params'] as EditProductLocationPageParams;
        }
        return EditProductLocationPage(
          params: params,
        );
      case RouteConfig.addProductLocation:
        return const AddProductLocationPage();
    }
  }

  GoRoute router({
    List<RouteBase> routes = const [],
  }) {
    return GoRoute(
      path: path,
      name: name,
      routes: routes,
      builder: (context, state) {
        final extra = state.extra;

        if (extra != null && extra is Map) {
          return widget(arguments: extra);
        }

        return widget();
      },
    );
  }
}
