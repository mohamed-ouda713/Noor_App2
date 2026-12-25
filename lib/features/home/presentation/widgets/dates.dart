import 'package:material_ui/material_ui.dart';
import 'package:hijri_date/hijri.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:intl/date_symbol_data_local.dart';
import 'package:noor_app/theme/app_text_styles.dart';

class DualDateHeader extends StatefulWidget {
  const DualDateHeader({super.key});

  @override
  State<DualDateHeader> createState() => _DualDateHeaderState();
}

class _DualDateHeaderState extends State<DualDateHeader> {
  bool _isReady = false;

  @override
  void initState() {
    super.initState();
    initializeDateFormatting('ar', null).then((_) {
      if (mounted) setState(() => _isReady = true);
    });
  }

  // دالة لتحويل الأرقام الإنجليزية (0-9) إلى أرقام عربية مشرقية (٠-٩) كما في التصميم
  String _toArabicNumbers(String input) {
    const english = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    const arabic = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    for (int i = 0; i < english.length; i++) {
      input = input.replaceAll(english[i], arabic[i]);
    }
    return input;
  }

  @override
  Widget build(BuildContext context) {
    if (!_isReady) return const SizedBox(height: 28);

    final now = DateTime.now();

    // 1. التاريخ الهجري: ١٥ جمادى الآخرة ١٤٤٨ هـ
    HijriDate.setLocal('ar');
    final hijri = HijriDate.fromDate(now);
    final hijriText = _toArabicNumbers(
      '${hijri.hDay} ${hijri.longMonthName} ${hijri.hYear} هـ',
    );

    // 2. التاريخ الميلادي: ٦ ديسمبر ٢٠٢٦ م
    final gregorianRaw = DateFormat('d MMMM y', 'ar').format(now);
    final gregorianText = _toArabicNumbers('$gregorianRaw م');

    return Directionality(
      textDirection: TextDirection.rtl,
      child: SizedBox(
        width: double.infinity,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            // اليمين: التاريخ الهجري
            Flexible(
              child: Text(
                hijriText,
                style: AppTextStyles.hijriDate,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 12),
            // اليسار: التاريخ الميلادي
            Text(gregorianText, style: AppTextStyles.gregorianDate),
          ],
        ),
      ),
    );
  }
}
