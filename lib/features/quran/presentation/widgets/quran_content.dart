import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:noor_app/core/constants/assets.dart';

class SurahCard extends StatelessWidget implements PreferredSizeWidget {
  const SurahCard({
    super.key,
    required this.title,
    required this.subTitle,

    required this.text,
    required this.icon,
  });
  final String title;
  final String subTitle;
  final dynamic icon;
  final String text;

  @override
  Size get preferredSize => const Size.fromHeight(100);

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          children: [
            // Play Button
            Container(
              width: 50,
              height: 50,
              decoration: const BoxDecoration(
                color: Color(0xff292923),
                shape: BoxShape.circle,
              ),
              child: Icon(icon),
            ),

            const SizedBox(width: 12),

            // Surah Information
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff292923),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subTitle,
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            // Reminder Button
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
              decoration: BoxDecoration(
                color: const Color(0xffEAE9DF),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Text(
                text,
                style: TextStyle(fontSize: 13, color: Color(0xff69664F)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
