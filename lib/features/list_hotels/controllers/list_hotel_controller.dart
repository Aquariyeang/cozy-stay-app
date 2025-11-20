import 'package:get/get.dart';

import '../data/models/hotel_model.dart';
import '../data/repo/hotel_repo.dart';

class ListHotelController extends GetxController {
  final hotelRepo = HotelRepo();
  RxBool isLoading = true.obs;
  var hotelInfo = <HotelData>[].obs;
  Future<void> fetchHotelInfoByProvinceId(int id) async {
    try {
      isLoading(true);
      await Future.delayed(Duration(seconds: 10), () {});
      final result = await hotelRepo.getHotelByProvinceId(id);
      hotelInfo.value = result!.data ?? [];
      print("Data in hotel controller : ${hotelInfo[0].name}");
    } finally {
      isLoading(false);
    }
  }
}
