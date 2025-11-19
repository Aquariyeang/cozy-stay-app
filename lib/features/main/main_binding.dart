import 'package:cozy_stay/features/main/home/controllers/carousel_controller.dart';
import 'package:cozy_stay/features/main/home/controllers/category_controller.dart';
import 'package:cozy_stay/features/main/home/controllers/province_controller.dart';
import 'package:get/get.dart';

import 'main_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(MainController());
    Get.put(MCarouselController());
    Get.put(ProvinceController());
    Get.put(CategoryController());
  }
}
