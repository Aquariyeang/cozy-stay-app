import 'package:cozy_stay/data/models/hotel_model.dart';

import '../../core/utils/constants/api_routes.dart';
import '../services/dio_client.dart';

class HotelRepo {
  final dioClient = DioClient();
  Future<HotelModel?> getHotelByProvinceId(int id) async {
    try {
      final response = await dioClient.dio.get(
        ApiRoute.getHotelByProvinceId + "/${id.toString()}",
      );
      final data = HotelModel.fromJson(response.data);
      if (data.success == true) {
        return data;
      } else {
        return null;
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
