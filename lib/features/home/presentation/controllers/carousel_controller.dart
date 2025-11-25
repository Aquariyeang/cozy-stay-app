import 'package:cozy_stay/features/home/domain/entities/carousel_entity.dart';
import 'package:cozy_stay/features/home/domain/usecases/home_use_cases.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class MCarouselController extends GetxController {
  final HomeUseCase useCase;
  MCarouselController({required this.useCase});
  RxBool isLoading = true.obs;
  var carouselList = <CarouselEntity>[].obs;
  Future<void> getCarousel() async {
    try {
      isLoading(true);
      await Future.delayed(Duration(seconds: 5));
      final result = await useCase.getCarousel();
      carouselList.addAll(result);
    } finally {
      isLoading(false);
    }
  }

  void onInit() {
    getCarousel();
    super.onInit();
  }
}
