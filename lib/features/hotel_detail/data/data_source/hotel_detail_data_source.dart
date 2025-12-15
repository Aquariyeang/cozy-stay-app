import 'package:cozy_stay/core/utils/constants/api_routes.dart';
import 'package:cozy_stay/core/utils/network/dio.dart';
import 'package:cozy_stay/features/hotel_detail/data/model/hotel_detail_data_model.dart';

class HotelDetailDataSource {
  final DioClientService _dioClientService;
  HotelDetailDataSource(this._dioClientService);

  Future<HotelDetailDataModel> getRoomTypesByHotelId({
    required int id,
    int? page,
    int limit = DioClientService.limit,
  }) async {
    try {
      print("Hotel iD : $id");
      final response = await _dioClientService.dio.get(
        ApiRoute.getAllRoomTypesByHotelId(id),
        queryParameters: {'page': page, 'limit': limit},
      );
      print(response);
      final data = HotelDetailDataModel.fromJson(response.data['data']);
      return data;
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
