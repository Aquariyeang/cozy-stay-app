import 'package:get/get.dart';
import '../../core/utils/network/dio.dart';
import 'main_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(DioClientService());
    Get.put(MainController());
  }
}
