import 'package:cozy_stay/features/profile/presentation/controllers/language_controller.dart';
import 'package:get/get.dart';

class LanguageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LanguageController(), fenix: true);
  }
}
