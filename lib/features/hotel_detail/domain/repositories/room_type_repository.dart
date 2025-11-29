import 'package:cozy_stay/features/hotel_detail/domain/entities/hotel_detail_data_entity.dart';

import '../../../../core/utils/network/dio.dart';

abstract class RoomTypeRepository {
  Future<HotelDetailDataEntity> getRoomType({
    required int id,
    int? page,
    int limit = DioClientService.limit,
  });
}
