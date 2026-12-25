import 'package:material_ui/material_ui.dart';

class LocalizationService extends ChangeNotifier {
  LocalizationService._();

  static final instance = LocalizationService._();

  static const supportedLocales = <Locale>[Locale('ar'), Locale('en')];

  Locale _locale = const Locale('ar');
  Locale get locale => _locale;

  bool get isArabic => _locale.languageCode == 'ar';

  Future<void> setLocale(Locale locale) async {
    if (!supportedLocales.contains(locale)) {
      return;
    }
    if (_locale == locale) {
      return;
    }
    _locale = locale;
    notifyListeners();
  }

  void setArabic() {
    setLocale(const Locale('ar'));
  }

  void setEnglish() {
    setLocale(const Locale('en'));
  }
}
