import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:noor_app/theme/app_colors.dart';
import 'package:noor_app/theme/app_text_styles.dart';

class QuickActions extends StatelessWidget {
  const QuickActions({super.key, required this.title, this.icon});
  final String title;
  final Widget? icon;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 111,
      height: 72,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppColors.whiteBackGround,
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ?icon,
          Text(title, style: AppTextStyles.quickActionLabel),
        ],
      ),
    );
  }
}
