import 'package:flutter/material.dart';
import 'package:noor_app/core/constants/app_strings.dart';
import 'package:noor_app/theme/app_colors.dart';
import 'package:noor_app/theme/app_text_styles.dart';

import 'app_nav_item.dart';

class AppFloatingNavBar extends StatelessWidget {
  final List<AppNavItem> items;
  final ValueChanged<int>? onItemTap;

  // إعدادات قابلة للتخصيص من الثيم أو من مكان الاستدعاء
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? itemColor;
  final Color? dotColor;
  final double height;
  final EdgeInsetsGeometry margin;
  final EdgeInsetsGeometry padding;
  final TextStyle? labelStyle;
  final List<BoxShadow>? shadows;

  const AppFloatingNavBar({
    super.key,
    required this.items,
    this.onItemTap,
    this.backgroundColor,
    this.borderColor,
    this.itemColor,
    this.dotColor,
    this.height = 74,
    this.margin = const EdgeInsets.fromLTRB(16, 0, 16, 16),
    this.padding = const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
    this.labelStyle,
    this.shadows,
  }) : assert(items.length >= 2, AppStrings.navMinimumItems);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final effectiveBg = backgroundColor ?? AppColors.tasbeehSurface;
    final effectiveBorder = borderColor ?? AppColors.tasbeehSurfaceBorder;
    final effectiveItemColor = itemColor ?? AppColors.tasbeehNavItem;
    final effectiveDotColor = dotColor ?? AppColors.tasbeehNavDot;

    return SafeArea(
      top: false,
      child: Container(
        margin: margin,
        height: height,
        padding: padding,
        decoration: BoxDecoration(
          color: effectiveBg,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: effectiveBorder, width: 1),
          boxShadow:
              shadows ??
              [
                BoxShadow(
                  color: AppColors.tasbeehShadow.withValues(alpha: 0.06),
                  blurRadius: 18,
                  offset: const Offset(0, 6),
                ),
              ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(items.length, (index) {
            final item = items[index];
            return Expanded(
              child: _NavBarTile(
                item: item,
                color: effectiveItemColor,
                dotColor: effectiveDotColor,
                labelStyle: labelStyle ?? theme.textTheme.labelMedium,
                onTap: () {
                  item.onTap?.call();
                  onItemTap?.call(index);
                },
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _NavBarTile extends StatelessWidget {
  final AppNavItem item;
  final Color color;
  final Color dotColor;
  final TextStyle? labelStyle;
  final VoidCallback onTap;

  const _NavBarTile({
    required this.item,
    required this.color,
    required this.dotColor,
    required this.labelStyle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(item.icon, size: 22, color: color),
                  if (item.showDot) ...[
                    const SizedBox(width: 4),
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: dotColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 4),
              Text(
                item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style:
                    labelStyle?.copyWith(color: color) ??
                    AppTextStyles.labelMedium.copyWith(
                      fontWeight: FontWeight.w500,
                      color: color,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
