import 'package:material_ui/material_ui.dart';
import 'package:noor_app/theme/app_text_styles.dart';

class SurahInformation extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Text('سورة الرحمن • الآية ١٣', style: AppTextStyles.surahTitle),
        Text('١٢ / ٢٠ صفحة', style: AppTextStyles.surahPageCount),
      ],
    );
  }
}
