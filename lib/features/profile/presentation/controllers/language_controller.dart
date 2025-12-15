import 'package:cozy_stay/core/utils/local_storage/local_storage.dart';
import 'package:get/get.dart';

import '../../../../core/utils/localize/language.dart';

class LanguageController extends GetxController {
  RxInt selectedIndex = 2.obs;
  final _storage = MyLocalStorage();
  void onChangeLanguage(int index) {
    selectedIndex(index);
    if (index == 1) {
      Language.changeLanguage('km');
    } else {
      Language.changeLanguage('en');
    }
  }

  @override
  void onInit() {
    super.onInit();
    String? langCode = _storage.readData('language');
    if (langCode == null) {
      selectedIndex(2);
    }
    if (langCode == 'km') {
      selectedIndex(1);
    } else {
      selectedIndex(2);
    }
  }
}
