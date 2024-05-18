import 'package:flutter/material.dart';

import '../../features/home/presentation/pages/home_page.dart';
import '../../features/notification/presentation/pages/notification_page.dart';
import '../../features/product/presentation/pages/history_submit_new_product_page.dart';
import '../../features/product/presentation/pages/scan_product_page.dart';
import '../../features/setting/presentation/pages/setting_page.dart';

enum BottomNavigationItem {
  home,
  historyProduct,
  scan,
  notifications,
  settings,
}

extension BottomNavigationItemParsing on BottomNavigationItem {
  String get label {
    switch (this) {
      case BottomNavigationItem.home:
        return 'Home';
      case BottomNavigationItem.historyProduct:
        return 'History';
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
      case BottomNavigationItem.historyProduct:
        return Icons.history_outlined;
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
      case BottomNavigationItem.historyProduct:
        return const HistorySubmitNewProductPage();
      case BottomNavigationItem.scan:
        return const ScanProductPage();
      case BottomNavigationItem.notifications:
        return const NotificationPage();
      case BottomNavigationItem.settings:
        return const SettingsPage();
    }
  }
}
