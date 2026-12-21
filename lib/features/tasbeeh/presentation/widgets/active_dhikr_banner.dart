import 'package:flutter/material.dart';
import 'package:noor_app/theme/app_colors.dart';
import 'package:noor_app/theme/app_text_styles.dart';

class ActiveDhikrBanner extends StatelessWidget {
  final String dhikr;
  final TextStyle? style;

  const ActiveDhikrBanner({super.key, required this.dhikr, this.style});

  @override
  Widget build(BuildContext context) {
    final effectiveStyle =
        style ??
        AppTextStyles.bodyLarge.copyWith(
          fontWeight: FontWeight.w600,
          color: AppColors.gold,
        );

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.15),
            end: Offset.zero,
          ).animate(animation),
          child: child,
        ),
      ),
      child: Text(
        dhikr,
        key: ValueKey(dhikr),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        textAlign: TextAlign.center,
        style: effectiveStyle,
      ),
    );
  }
}
