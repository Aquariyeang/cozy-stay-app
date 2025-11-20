import 'package:cozy_stay/data/models/hotel_model.dart';
import 'package:cozy_stay/data/repositories/hotel_repo.dart';
import 'package:get/get.dart';

class ListHotelController extends GetxController {
  final hotelRepo = HotelRepo();
  RxBool isLoading = true.obs;
  var hotelInfo = <HotelData>[].obs;
  Future<void> fetchHotelInfoByProvinceId(int id) async {
    try {
      isLoading(true);
      await Future.delayed(Duration(seconds: 50), () {});
      final result = await hotelRepo.getHotelByProvinceId(id);
      hotelInfo.value = result!.data ?? [];
      print("Data in hotel controller : ${hotelInfo[0].name}");
    } finally {
      isLoading(false);
    }
  }
}
