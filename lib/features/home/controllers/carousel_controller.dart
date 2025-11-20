import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../data/models/carousel_model.dart';
import '../data/repo/carousel_repo.dart';

class MCarouselController extends GetxController {
  final carouselRepo = CarouselRepo();
  RxBool isLoading = true.obs;
  var carouselList = <CarouselData>[].obs;
  Future<void> getCarousel() async {
    try {
      isLoading(true);
      await Future.delayed(Duration(seconds: 5));
      final result = await carouselRepo.fetchCarousel();
      print("Data is ${result!.data.toString()}");
      carouselList.value = result.data ?? [];
    } finally {
      isLoading(false);
    }
  }

  void onInit() {
    getCarousel();
    super.onInit();
  }
}
