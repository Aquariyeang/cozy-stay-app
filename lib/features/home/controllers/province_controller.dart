import 'package:cozy_stay/features/home/data/models/province_model.dart';
import 'package:cozy_stay/features/home/data/repo/province_repo.dart';
import 'package:get/get.dart';

class ProvinceController extends GetxController {
  final ProvinceRepo provinceRepo = ProvinceRepo();
  var provinceList = <ProvinceData>[].obs;
  RxBool isLoading = true.obs;
  Future<void> getAllProvince() async {
    try {
      isLoading(true);
      await Future.delayed(Duration(seconds: 5));
      final result = await provinceRepo.getAllProvinces();
      print("$result");
      provinceList.value = result!.data ?? [];
    } finally {
      isLoading(false);
    }
  }

  @override
  void onInit() {
    getAllProvince();
    super.onInit();
  }
}
