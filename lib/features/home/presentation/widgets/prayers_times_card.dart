import 'package:material_ui/material_ui.dart';
import 'package:noor_app/theme/app_colors.dart';
import 'package:noor_app/theme/app_text_styles.dart';

class PrayerTimesCard extends StatelessWidget {
  const PrayerTimesCard({
    super.key,
    required this.nextPrayerName,
    required this.countdownLabel,
    required this.prayers,
    required this.activeIndex,
  });

  final String nextPrayerName;
  final String countdownLabel;
  final List<PrayerSlot> prayers;
  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
        decoration: BoxDecoration(
          color: AppColors.fieldFillColor,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: AppColors.borderColor),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                const CircleAvatar(radius: 6, backgroundColor: AppColors.gold),
                const SizedBox(width: 10),
                Text(
                  'الصلاة القادمة: $nextPrayerName',
                  style: AppTextStyles.nextPrayerTitle,
                ),
                const Spacer(),
                Text(countdownLabel, style: AppTextStyles.prayerCountdown),
              ],
            ),
            const SizedBox(height: 14),
            const Divider(
              height: 1,
              thickness: 1,
              color: AppColors.borderColor,
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: List.generate(prayers.length, (index) {
                final item = prayers[index];
                final isActive = index == activeIndex;

                return Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 6,
                    ),
                    decoration: isActive
                        ? BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: AppColors.accent,
                              width: 1.4,
                            ),
                          )
                        : null,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          item.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: isActive
                              ? AppTextStyles.activePrayerName
                              : AppTextStyles.inactivePrayerName,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item.time,
                          maxLines: 1,
                          style: AppTextStyles.prayerTime,
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

class PrayerSlot {
  const PrayerSlot(this.name, this.time);
  final String name;
  final String time;
}
