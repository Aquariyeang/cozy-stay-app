import 'package:get/get.dart';

import 'list_hotel_controller.dart';

class ListHotelBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ListHotelController());
  }
}
