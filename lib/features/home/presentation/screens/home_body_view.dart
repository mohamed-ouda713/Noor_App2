import 'package:material_ui/material_ui.dart';
import 'package:noor_app/core/constants/assets.dart';
import 'package:noor_app/features/home/presentation/widgets/daily_inspiration.dart';
import 'package:noor_app/features/home/presentation/widgets/daily_wird_card.dart';
import 'package:noor_app/features/home/presentation/widgets/home_bottom_nav.dart';
import 'package:noor_app/core/widgets/custom_app_bar.dart';
import 'package:noor_app/features/home/presentation/widgets/dates.dart';
import 'package:noor_app/features/home/presentation/widgets/prayers_times_card.dart';
import 'package:noor_app/features/home/presentation/widgets/quick_actions.dart';

class HomeBodyView extends StatelessWidget {
  const HomeBodyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SingleChildScrollView(
        child: Column(
          spacing: 16,
          children: [
            CustomAppBar(
              isItCenter: false,
              image1: Assets.imagesSettings,
              title: 'نور',
              subTitle: 'السلام عليكم، عبد الله',
              image2: Assets.imagesNoorIcon,
            ),

            DualDateHeader(),

            DailyWirdCard(),

            PrayerTimesCard(
              nextPrayerName: 'العصر',
              countdownLabel: "بعد ٣٢ دقيقة",
              prayers: const [
                PrayerSlot('الفجر', '٠٤:٣٠'),
                PrayerSlot('الظهر', '١٢:٠٠'),
                PrayerSlot('العصر', '٠٣:١٨'),
                PrayerSlot('المغرب', '٠٥:٣٩'),
                PrayerSlot('العشاء', '٠٧:٠٩'),
              ],
              activeIndex: 2,
            ),

            Row(
              children: [
                QuickActions(
                  icon: Icon(
                    Icons.menu_book_outlined,
                    color: Color(0xff756333),
                  ),
                  title: "القرآن الكريم",
                ),
                Spacer(),
                QuickActions(
                  icon: Icon(Icons.spa_outlined, color: Color(0xff756333)),
                  title: "الأذكار",
                ),
                Spacer(),
                QuickActions(
                  icon: Icon(Icons.explore_outlined, color: Color(0xff756333)),
                  title: "الصلاة والقبلة",
                ),
              ],
            ),

            DailyInspiration(),

            CustomBottomNavBar(),
          ],
        ),
      ),
    );
  }
}
