import 'package:flutter/material.dart';
import 'package:noor_app/core/constants/app_strings.dart';
import 'package:noor_app/theme/app_colors.dart';
import 'package:noor_app/theme/app_text_styles.dart';

class ResetTasbeehButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String label;

  const ResetTasbeehButton({
    super.key,
    required this.onPressed,
    this.label = AppStrings.tasbeehReset,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: const Icon(Icons.refresh_rounded, size: 20),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.resetTasbeehForeground,
        backgroundColor: AppColors.tasbeehSurface,
        side: const BorderSide(color: AppColors.tasbeehProgressTrack),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 13),
        shape: const StadiumBorder(),
        textStyle: AppTextStyles.labelMedium.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
