import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:noor_app/core/constants/assets.dart';
import 'package:noor_app/core/widgets/custom_app_bar.dart';
import 'package:noor_app/core/widgets/custom_surah_button.dart';
import 'package:noor_app/features/home/presentation/widgets/home_bottom_nav.dart';
import 'package:noor_app/features/quran/presentation/widgets/quran_card.dart';
import 'package:noor_app/features/quran/presentation/widgets/quran_content.dart';

class ReadingSurahBodyView extends StatelessWidget {
  const ReadingSurahBodyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SingleChildScrollView(
        child: Column(
          spacing: 16,
          children: [
            CustomAppBar(
              isItCenter: true,
              image1: Assets.imagesSaveIcon,
              title: "سورة الفاتحة",
              subTitle: "مكية • ٧ آيات • صفحة ١",
              image2: Assets.imagesArrowIcon,
            ),
            CustomSurahButton(),
            QuranCard(),
            SurahCard(
              icon: Icons.play_arrow_outlined,
              title: "تلاوة سورة الفاتحة",
              subTitle: "القارئ: مشاري راشد العفاسي",
              text: "تذكير الورد",
            ),
            CustomBottomNavBar(),
          ],
        ),
      ),
    );
  }
}
