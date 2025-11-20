import 'package:cozy_stay/features/home/data/models/carousel_model.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import '../../../../core/utils/constants/api_routes.dart';
import '../../../../data/services/dio_client.dart';

class CarouselRepo {
  final dioClient = DioClient();
  Future<CarouselModel?> fetchCarousel() async {
    try {
      final response = await dioClient.dio.get(ApiRoute.getCarousel);
      final result = CarouselModel.fromJson(response.data);
      if (result.success == true) {
        return result;
      } else {
        Get.snackbar("Something went wrong", result.message.toString());
        return null;
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
