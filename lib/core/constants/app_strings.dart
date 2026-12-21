abstract final class AppStrings {
  AppStrings._();

  // Brand
  static const String appName = 'نور';
  static const String tagline = 'نورٌ لقلبك، ورفيقٌ ليومك.';

  // Onboarding
  static const String welcomeTitle = 'أهلًا بك في نور';
  static const String onboardingDescription =
      'رفيقك اليومي للقرآن والأذكار ومواقيت الصلاة، لتجعل يومك أكثر طمأنينة وقربًا من الله.';
  static const String startJourney = 'ابدأ رحلتك';
  static const String journeyHeadline = 'رحلتك إلى الطمأنينة تبدأ هنا';

  // Navigation & Home
  static const String defaultUserName = 'عبد الله';
  static String greetingWithName(String name) => 'السلام عليكم، $name';
  static const String home = 'الرئيسية';
  static const String quranCompanion = 'رفيقك القرآني';
  static const String prayerAndQibla = 'الصلاة والقبلة';
  static const String adhkar = 'الأذكار';
  static const String quran = 'القرآن الكريم';

  // Daily Wird
  static const String dailyWird = 'ورد اليوم';
  static const String currentVerse = 'سورة الرحمن • الآية ١٣';
  static const String surahMetadata = 'مدنية • ٧٨ آية • صفحة ٥٣١';
  static const String dailyGoal = 'الهدف اليومي: ٢٠';
  static const String currentJuzPage = 'صفحة من الجزء السابع والعشرين';
  static const String completionPercentage = '٦٠٪ منجز';
  static const String continueReading = 'متابعة القراءة';
  static String pagesProgress(int current, int total) =>
      'الصفحة $current من $total';

  // Prayer Times
  static const String fajr = 'الفجر';
  static const String dhuhr = 'الظهر';
  static const String asr = 'العصر';
  static const String maghrib = 'المغرب';
  static const String isha = 'العشاء';

  // Search & Tranquility
  static const String searchAndTranquility = 'البحث والطمأنينة';
  static const String searchPrompt = 'ابحث في السور والأذكار ومشاعر القلب';
  static const String searchHint =
      'ابحث عن سورة، ذكر، أو شعور (الطمأنينة، الرزق)...';
  static const String heartTranquility = 'طمأنينة القلب';
  static const String feelingsPrompt = 'أشعر بالقلق، أبحث عن الطمأنينة...';
  static const String emotionalSearchDescription =
      'اكتب ما تشعر به، وابحث عن آيات وأدعية تطمئن قلبك.';

  // Adhkar
  static const String greatAndForbearingDhikr =
      'لَا إِلَهَ إِلَّا اللَّهُ الْعَظِيمُ الْحَلِيمُ';
  static const String sayyidAlIstighfar = 'سيد الاستغفار';

  // Tasbeeh
  static const String tasbeehTitle = 'المسبحة الإلكترونية';
  static const String tasbeehSubtitle = 'ذكرٌ وطمأنينة';
  static const String tasbeehReset = 'إعادة التسبيح';
  static const String tasbeehCustomTarget = 'هدف مخصص';
  static const String tasbeehCustomTargetHint = 'أدخل عدد التسبيحات';
  static const String cancel = 'إلغاء';
  static const String save = 'حفظ';
  static const String tasbeehPressHint = 'اضغط للتسبيح';
  static const String tasbeehGoalLabel = 'الهدف:';
  static const String tasbeehCustom = 'مخصص';
  static const String subhanAllah = 'سبحان الله';
  static const String alhamdulillah = 'الحمد لله';
  static const String allahuAkbar = 'الله أكبر';
  static const String navMinimumItems = 'يجب تمرير عنصرين على الأقل في الشريط';
  static const String navQuran = 'القرآن';
  static const String navPrayer = 'الصلاة';
  static const String tapToTasbeeh = 'اضغط للتسبيح';

  static String tasbeehGoalProgress(int currentCount, int targetCount) =>
      '$currentCount من $targetCount • الهدف: $targetCount تسبيحة';
}
