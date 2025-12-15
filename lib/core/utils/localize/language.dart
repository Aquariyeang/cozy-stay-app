import 'dart:ui';

import 'package:cozy_stay/core/utils/local_storage/local_storage.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class Language {
  static const String _key = 'language';
  static final _storage = MyLocalStorage();
  static Locale getLocale() {
    String? langCode = _storage.readData(_key);
    if (langCode == null) {
      return const Locale('en', 'US');
    }

    if (langCode == 'km') {
      return const Locale('km', 'KH');
    }
    return const Locale('en', 'US');
  }

  // Save & change language
  static void changeLanguage(String langCode) {
    Locale locale = langCode == 'km'
        ? const Locale('km', 'KH')
        : const Locale('en', 'US');
    _storage.saveData(_key, langCode);
    Get.updateLocale(locale);
  }
}
