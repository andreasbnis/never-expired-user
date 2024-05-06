import 'package:flutter/material.dart';

import '../../features/home/presentation/pages/home_page.dart';
import '../../features/notification/presentation/pages/notification_page.dart';
import '../../features/product/presentation/pages/scan_product_page.dart';
import '../../features/product/presentation/pages/search_product_page.dart';
import '../../features/setting/presentation/pages/setting_page.dart';

enum BottomNavigationItem {
  home,
  searchProduct,
  scan,
  notifications,
  settings,
}

extension BottomNavigationItemParsing on BottomNavigationItem {
  String get label {
    switch (this) {
      case BottomNavigationItem.home:
        return 'Home';
      case BottomNavigationItem.searchProduct:
        return 'Search';
      case BottomNavigationItem.scan:
        return 'Scan';
      case BottomNavigationItem.notifications:
        return 'Notifications';
      case BottomNavigationItem.settings:
        return 'Settings';
    }
  }

  IconData? get iconData {
    switch (this) {
      case BottomNavigationItem.home:
        return Icons.home_outlined;
      case BottomNavigationItem.searchProduct:
        return Icons.manage_search_outlined;
      case BottomNavigationItem.scan:
        return null;
      case BottomNavigationItem.notifications:
        return Icons.notifications_outlined;
      case BottomNavigationItem.settings:
        return Icons.settings_outlined;
    }
  }

  Widget get bodyWidget {
    switch (this) {
      case BottomNavigationItem.home:
        return const HomePage();
      case BottomNavigationItem.searchProduct:
        return const SearchProductPage();
      case BottomNavigationItem.scan:
        return const ScanProductPage();
      case BottomNavigationItem.notifications:
        return const NotificationPage();
      case BottomNavigationItem.settings:
        return const SettingsPage();
    }
  }
}
