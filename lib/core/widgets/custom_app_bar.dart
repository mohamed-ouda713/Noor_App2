import 'package:flutter/material.dart';
import 'package:noor_app/theme/app_colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    required this.title,
    required this.subtitle,
    this.onBack,
    this.onSettings,
    this.iconSize,
    this.iconColor = AppColors.appBarIcon,
    this.backgroundColor,
    this.leadingIcon,
    this.titleStyle,
    this.subtitleStyle,
    this.trailingIcon,
    this.leadingBackgroundColor,
    this.trailingBackgroundColor,
  });

  final String title;
  final String subtitle;
  final VoidCallback? onBack;
  final VoidCallback? onSettings;
  final double? iconSize;
  final Color iconColor;

  /// Override only for an intentional app-bar background exception.
  final Color? backgroundColor;
  final IconData? leadingIcon;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;
  final IconData? trailingIcon;
  final Color? leadingBackgroundColor;
  final Color? trailingBackgroundColor;

  @override
  Size get preferredSize => const Size.fromHeight(84);

  @override
  Widget build(BuildContext context) {
    final borderColor = iconColor.withValues(alpha: 0.14);

    return Material(
      color: backgroundColor ?? Theme.of(context).scaffoldBackgroundColor,
      child: Row(
        children: [
          _CircleActionButton(
            backgroundColor: leadingBackgroundColor,
            icon: leadingIcon ?? Icons.arrow_forward,
            size: iconSize ?? 22.0,
            color: iconColor,
            borderColor: borderColor,
            onPressed: onBack ?? () => Navigator.maybePop(context),
          ),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: titleStyle,
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: subtitleStyle,
                ),
              ],
            ),
          ),
          _CircleActionButton(
            backgroundColor: trailingBackgroundColor,
            icon: trailingIcon ?? Icons.settings_outlined,
            size: iconSize ?? 22.0,
            color: iconColor,
            borderColor: borderColor,
            onPressed: onSettings ?? () {},
          ),
        ],
      ),
    );
  }
}

class _CircleActionButton extends StatelessWidget {
  const _CircleActionButton({
    required this.icon,
    required this.size,
    required this.color,
    required this.borderColor,
    required this.onPressed,
    this.backgroundColor,
  });

  final IconData icon;
  final double size;
  final Color color;
  final Color borderColor;
  final VoidCallback onPressed;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4.0),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: backgroundColor ?? Colors.transparent,
        border: Border.all(color: borderColor, width: 1.2),
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(icon, size: size, color: color),
        padding: EdgeInsets.zero,
      ),
    );
  }
}
