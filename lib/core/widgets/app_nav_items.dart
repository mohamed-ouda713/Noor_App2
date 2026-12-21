import 'package:flutter/material.dart';
import 'package:noor_app/core/constants/app_strings.dart';

import 'app_nav_item.dart';

class AppNavItems {
  static const List<AppNavItem> defaultItems = [
    AppNavItem(id: 'home', label: AppStrings.home, icon: Icons.home_outlined),
    AppNavItem(
      id: 'quran',
      label: AppStrings.navQuran,
      icon: Icons.menu_book_outlined,
    ),
    AppNavItem(
      id: 'adhkar',
      label: AppStrings.adhkar,
      icon: Icons.auto_awesome_outlined,
    ),
    AppNavItem(
      id: 'prayer',
      label: AppStrings.navPrayer,
      icon: Icons.access_time_outlined,
    ),
  ];
}
