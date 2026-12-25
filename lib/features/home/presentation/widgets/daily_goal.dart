import 'package:material_ui/material_ui.dart';
import 'package:noor_app/theme/app_text_styles.dart';

class DailyGoal extends StatelessWidget {
  const DailyGoal({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      'الهدف اليومي: ٢٠ صفحة من الجزء السابع والعشرين',
      textAlign: TextAlign.right,
      style: AppTextStyles.dailyGoal,
    );
  }
}
