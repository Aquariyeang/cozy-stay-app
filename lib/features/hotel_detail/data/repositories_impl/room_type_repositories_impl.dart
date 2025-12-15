import 'package:cozy_stay/features/hotel_detail/data/data_source/hotel_detail_data_source.dart';
import 'package:cozy_stay/features/hotel_detail/domain/entities/hotel_detail_data_entity.dart';
import 'package:cozy_stay/features/hotel_detail/domain/repositories/room_type_repository.dart';

import '../../../../core/utils/network/dio.dart';

class RoomTypeRepositoriesImpl implements RoomTypeRepository {
  final HotelDetailDataSource _hotelDetailDataSource;
  RoomTypeRepositoriesImpl(this._hotelDetailDataSource);
  @override
  Future<HotelDetailDataEntity> getRoomType({
    required int id,
    int? page,
    int limit = DioClientService.limit,
  }) async {
    return await _hotelDetailDataSource.getRoomTypesByHotelId(
      id: id,
      page: page,
      limit: limit,
    );
  }
}
