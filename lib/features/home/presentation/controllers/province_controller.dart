import 'package:cozy_stay/features/home/domain/entities/province_entity.dart';
import 'package:get/get.dart';

import '../../domain/usecases/home_use_cases.dart';

class ProvinceController extends GetxController {
  final HomeUseCase useCase;
  ProvinceController({required this.useCase});
  //-------------------------------------//
  int page = 1;
  RxBool isLoadingMore = false.obs;
  RxBool hasMoreData = true.obs;
  //-------------------------------------//
  var provinceList = <ProvinceEntity>[].obs;
  RxBool isLoading = false.obs;
  //----------------Get List of Provinces---------------------//
  Future<void> fetchAllProvince() async {
    if (isLoading.value) return;
    isLoading(true);
    await Future.delayed(Duration(seconds: 5));
    final result = await useCase.getProvincesList(page: page, limit: 10);
    if (result.isEmpty) {
      hasMoreData(false);
    } else {
      provinceList.addAll(result);
    }
    isLoading(false);
  }

  @override
  void onInit() {
    fetchAllProvince();
    super.onInit();
  }
}
