import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:noor_app/features/quran/presentation/screens/reading_surah_body_view.dart';
import 'package:noor_app/theme/app_colors.dart';

class ReadingSurah extends StatelessWidget {
  const ReadingSurah({super.key});
  static const String readingSurah = '/reading-surah';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryAppColor,
      body: SafeArea(top: true, child: ReadingSurahBodyView()),
    );
  }
}
