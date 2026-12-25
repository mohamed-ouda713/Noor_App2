import 'package:material_ui/material_ui.dart';
import 'package:noor_app/core/widgets/custom_text_field.dart';
import 'package:noor_app/theme/app_colors.dart';
import 'package:noor_app/theme/app_text_styles.dart';

class DailyInspiration extends StatelessWidget {
  const DailyInspiration({
    super.key,
    this.controller,
    this.onChanged,
    this.onSubmitted,
  });

  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
        decoration: BoxDecoration(
          color: AppColors.whiteBackGround,
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: AppColors.borderColor),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'ماذا يحتاج قلبك اليوم؟',
              style: AppTextStyles.dailyInspirationTitle,
            ),
            const SizedBox(height: 10),
            const Text(
              'اكتب ما تشعر به، وابحث عن آيات وأدعية تطمئن قلبك.',
              style: AppTextStyles.dailyInspirationSubtitle,
            ),
            const SizedBox(height: 22),
            CustomTextField(
              controller: controller,
              onChanged: onChanged,
              onSubmitted: onSubmitted,
            ),
          ],
        ),
      ),
    );
  }
}
