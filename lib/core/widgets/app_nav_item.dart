import 'package:flutter/material.dart';

class AppNavItem {
  final String id;
  final String label;
  final IconData icon;
  final bool showDot;
  final VoidCallback? onTap;

  const AppNavItem({
    required this.id,
    required this.label,
    required this.icon,
    this.showDot = false,
    this.onTap,
  });

  AppNavItem copyWith({
    String? id,
    String? label,
    IconData? icon,
    bool? showDot,
    VoidCallback? onTap,
  }) {
    return AppNavItem(
      id: id ?? this.id,
      label: label ?? this.label,
      icon: icon ?? this.icon,
      showDot: showDot ?? this.showDot,
      onTap: onTap ?? this.onTap,
    );
  }
}
