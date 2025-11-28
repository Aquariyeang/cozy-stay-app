import 'package:cozy_stay/features/hotel_detail/domain/entities/room_type_data_entity.dart';

import '../../../../core/utils/network/dio.dart';

abstract class RoomTypeRepository {
  Future<RoomTypeDataEntity> getRoomType({
    required int id,
    int? page,
    int limit = DioClientService.limit,
  });
}
