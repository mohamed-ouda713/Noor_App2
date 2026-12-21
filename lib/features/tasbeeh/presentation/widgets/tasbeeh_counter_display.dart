import 'package:flutter/material.dart';
import 'package:noor_app/theme/app_colors.dart';
import 'package:noor_app/theme/app_text_styles.dart';

class TasbeehCounterDisplay extends StatelessWidget {
  final int count;
  final TextStyle? style;

  const TasbeehCounterDisplay({super.key, required this.count, this.style});

  @override
  Widget build(BuildContext context) {
    final effectiveStyle =
        style ??
        AppTextStyles.displayLarge.copyWith(
          fontWeight: FontWeight.w700,
          color: AppColors.appBarIcon,
        );

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 160),
      transitionBuilder: (child, animation) => ScaleTransition(
        scale: Tween<double>(begin: 0.92, end: 1.0).animate(animation),
        child: FadeTransition(opacity: animation, child: child),
      ),
      child: Text(
        '$count',
        key: ValueKey(count),
        textAlign: TextAlign.center,
        style: effectiveStyle,
      ),
    );
  }
}
