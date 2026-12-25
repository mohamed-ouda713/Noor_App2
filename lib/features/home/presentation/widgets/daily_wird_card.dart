import 'package:material_ui/material_ui.dart';
import 'package:noor_app/core/widgets/custom_button_widget.dart';
import 'package:noor_app/features/home/presentation/widgets/daily_goal.dart';
import 'package:noor_app/features/home/presentation/widgets/header.dart';
import 'package:noor_app/features/home/presentation/widgets/progress_bar.dart';
import 'package:noor_app/features/home/presentation/widgets/surah_information.dart';

class DailyWirdCard extends StatelessWidget {
  const DailyWirdCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xffDDDDD2)),
      ),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Header(),

            const SizedBox(height: 24),

            SurahInformation(),

            const SizedBox(height: 10),

            ProgressBar(),

            const SizedBox(height: 10),

            DailyGoal(),

            const SizedBox(height: 24),

            // Continue reading button
            CustomReadingButton(Icon(Icons.menu_book), title: 'متابعة القراءة'),
          ],
        ),
      ),
    );
  }
}
