import 'package:material_ui/material_ui.dart';

import 'package:noor_app/theme/app_text_styles.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('رفيقك القرآني', style: AppTextStyles.quranCompanion),
            const SizedBox(height: 8),
            Text('ورد اليوم', style: AppTextStyles.dailyWirdTitle),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xffEAE9DF),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text('٦٠٪ منجز', style: AppTextStyles.dailyWirdProgress),
        ),
      ],
    );
  }
}
