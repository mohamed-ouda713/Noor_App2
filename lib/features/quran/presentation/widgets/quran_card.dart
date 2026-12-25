import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:noor_app/theme/app_colors.dart';
import 'package:noor_app/theme/app_text_styles.dart';

class QuranCard extends StatelessWidget {
  const QuranCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 460),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 26),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(38),
        border: Border.all(color: const Color(0xffDCD9CE), width: 1.2),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header
          Header(),

          const SizedBox(height: 12),

          const Divider(color: Color(0xffDDDAD1)),

          const SizedBox(height: 15),

          QuranContent(),

          const SizedBox(height: 20),

          const Divider(color: Color(0xffDDDAD1)),

          const SizedBox(height: 12),

          // Footer
          Footer(),
        ],
      ),
    );
  }
}

class Footer extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: const [
            Icon(Icons.menu_book_outlined, color: AppColors.iconColor),
            SizedBox(width: 5),
            Text(
              'التفسير الميسر',
              style: AppTextStyles.dailyInspirationSubtitle,
            ),
          ],
        ),
        Row(
          children: const [
            Icon(Icons.bookmark_border, color: AppColors.iconColor),
            SizedBox(width: 5),
            Text('المحفوظات', style: AppTextStyles.dailyInspirationSubtitle),
          ],
        ),
      ],
    );
  }
}

class QuranContent extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Text(
        'الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ ۞ '
        'الرَّحْمَٰنِ الرَّحِيمِ ۞ '
        'مَالِكِ يَوْمِ الدِّينِ ۞ '
        'إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ ۞ '
        'اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ ۞ '
        'صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ '
        'غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَا الضَّالِّينَ',
        textAlign: TextAlign.justify,
        style: GoogleFonts.amiriQuran(
          fontSize: 27,
          height: 2,
          color: Colors.black,
        ),
      ),
    );
  }
}

class Header extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
      style: GoogleFonts.amiriQuran(
        fontSize: 23,
        color: const Color(0xff716B42),
      ),
      textAlign: TextAlign.center,
    );
  }
}
