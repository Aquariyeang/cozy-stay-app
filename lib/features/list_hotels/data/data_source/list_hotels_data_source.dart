import 'package:cozy_stay/core/utils/constants/api_routes.dart';
import 'package:cozy_stay/features/list_hotels/data/models/hotel_model.dart';
import 'package:cozy_stay/features/list_hotels/domain/entities/hotel_data_entity.dart';

import '../../../../core/utils/network/dio.dart';

class ListHotelsDataSource {
  final DioClientService _dioClientService;
  ListHotelsDataSource(this._dioClientService);

  Future<List<HotelModel>> getHotelsList(
    int id, {
    int page = 1,
    int limit = 10,
  }) async {
    try {
      final response = await _dioClientService.dio.get(
        "${ApiRoute.getHotelByProvinceId}/$id",
        queryParameters: {'page': page, 'limit': limit},
      );
      print(response);
      return (response.data['data']['data'] as List<dynamic>)
          .map((e) => HotelModel.fromJson(e))
          .toList();
    } catch (e) {
      throw Exception(e);
    }
  }
}
