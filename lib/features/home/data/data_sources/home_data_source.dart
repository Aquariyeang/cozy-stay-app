import 'package:cozy_stay/core/utils/constants/api_routes.dart';
import 'package:cozy_stay/core/widgets/dialogs/error_dialog.dart';
import 'package:cozy_stay/features/home/data/models/category_model.dart';
import 'package:cozy_stay/features/home/data/models/province_model.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import '../../../../core/utils/network/dio.dart';
import '../models/carousel_model.dart';

class HomeDataSource {
  final DioClientService dioClientService;
  HomeDataSource({required this.dioClientService});

  Future<List<CarouselModel>> getCarousel() async {
    try {
      final response = await dioClientService.dio.get(ApiRoute.getCarousel);
      final List<dynamic> list = response.data['data'];
      print(list);
      return list.map((e) => CarouselModel.fromJson(e)).toList();
    } catch (e) {
      showErrorDialog(Get.context!, e.toString());
      throw Exception(e);
    }
  }

  Future<List<CategoryModel>> getCategoryList() async {
    try {
      final response = await dioClientService.dio.get(
        ApiRoute.getAllCategories,
      );
      List<dynamic> list = response.data['data'];
      return list.map((e) => CategoryModel.fromJson(e)).toList();
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<ProvinceDataModel> getProvincesList({
    int page = 1,
    int limit = DioClientService.limit,
  }) async {
    try {
      final response = await dioClientService.dio.get(
        ApiRoute.getAllProvinces,
        queryParameters: {'page': page, 'limit': DioClientService.limit},
      );
      return ProvinceDataModel.fromJson(response.data['data']);
    } catch (e) {
      throw Exception(e);
    }
  }
}
