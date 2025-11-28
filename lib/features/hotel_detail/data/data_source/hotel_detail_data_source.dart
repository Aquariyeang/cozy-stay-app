import 'package:cozy_stay/core/utils/constants/api_routes.dart';
import 'package:cozy_stay/core/utils/network/dio.dart';
import 'package:cozy_stay/features/hotel_detail/data/model/room_type_data_model.dart';
import 'package:cozy_stay/features/hotel_detail/data/model/room_type_response_model.dart';

class HotelDetailDataSource {
  final DioClientService _dioClientService;
  HotelDetailDataSource(this._dioClientService);

  Future<RoomTypeDataModel> getRoomTypesByHotelId(
    int id, {
    int? page,
    int limit = DioClientService.limit,
  }) async {
    try {
      final response = await _dioClientService.dio.get(
        ApiRoute.getAllRoomTypesByHotelId(id),
        queryParameters: {'page': page, 'limit': limit},
      );
      final data = RoomTypeDataModel.fromJson(response.data['data']);
      return data;
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
