import 'package:cozy_stay/features/list_hotels/domain/entities/hotel_enity.dart';
import 'package:cozy_stay/features/list_hotels/domain/use_case/list_hotel_use_case.dart';
import 'package:get/get.dart';

class ListHotelController extends GetxController {
  final ListHotelUseCase useCase;
  ListHotelController({required this.useCase});
  //----------------------------------------//
  RxBool isLoading = false.obs;
  RxBool isLoadingMore = false.obs;
  RxBool hasMoreData = true.obs;
  int page = 1;
  var hotelList = <HotelEntity>[].obs;
  //----------------------------------------//
  Future<void> fetchHotelInfoByProvinceId(int id) async {
    if (isLoading.value) return;
    isLoading(true);
    final result = await useCase.getHotelsList(id);
    hotelList.addAll(result);
    isLoading(false);
  }
}
