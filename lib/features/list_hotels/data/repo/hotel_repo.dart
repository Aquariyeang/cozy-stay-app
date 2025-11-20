import '../../../../core/utils/constants/api_routes.dart';
import '../../../../data/services/dio_client.dart';
import '../models/hotel_model.dart';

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
