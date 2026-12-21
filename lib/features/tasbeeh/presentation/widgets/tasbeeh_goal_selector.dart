import 'package:flutter/material.dart';
import 'package:noor_app/core/constants/app_strings.dart';
import 'package:noor_app/theme/app_colors.dart';
import 'package:noor_app/theme/app_text_styles.dart';

class TasbeehGoalSelector extends StatelessWidget {
  final int currentCount;
  final int targetCount;
  final bool isCustomTarget;
  final List<int> presetTargets;
  final ValueChanged<int> onSelectTarget;
  final VoidCallback onCustomTap;

  const TasbeehGoalSelector({
    super.key,
    required this.currentCount,
    required this.targetCount,
    required this.onSelectTarget,
    required this.onCustomTap,
    this.isCustomTarget = false,
    this.presetTargets = const [30, 33, 100],
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          AppStrings.tasbeehGoalProgress(currentCount, targetCount),
          textAlign: TextAlign.center,
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.tasbeehGoalText,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            Text(
              AppStrings.tasbeehGoalLabel,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.tasbeehGoalLabel,
                fontWeight: FontWeight.w500,
              ),
            ),
            ...presetTargets.map((target) {
              final isSelected = !isCustomTarget && targetCount == target;
              return _GoalChip(
                label: '$target',
                isSelected: isSelected,
                onTap: () => onSelectTarget(target),
              );
            }),
            _GoalChip(
              label: AppStrings.tasbeehCustom,
              isSelected: isCustomTarget,
              onTap: onCustomTap,
            ),
          ],
        ),
      ],
    );
  }
}

class _GoalChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _GoalChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = isSelected
        ? AppColors.tasbeehGoalSelectedBackground
        : AppColors.tasbeehSurface;
    final borderColor = isSelected
        ? AppColors.tasbeehGoalSelectedBorder
        : AppColors.tasbeehGoalUnselectedBorder;
    final textColor = isSelected
        ? AppColors.tasbeehGoalSelectedText
        : AppColors.tasbeehGoalUnselectedText;

    return Material(
      color: bgColor,
      shape: StadiumBorder(side: BorderSide(color: borderColor)),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          child: Text(
            label,
            style: AppTextStyles.bodyMedium.copyWith(
              color: textColor,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
