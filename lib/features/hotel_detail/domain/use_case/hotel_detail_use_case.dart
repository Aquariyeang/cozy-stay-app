import 'package:cozy_stay/features/hotel_detail/domain/entities/room_type_data_entity.dart';
import 'package:cozy_stay/features/hotel_detail/domain/repositories/room_type_repository.dart';

import '../../../../core/utils/network/dio.dart';

class HotelDetailUseCase {
  final RoomTypeRepository repository;
  HotelDetailUseCase(this.repository);
  Future<RoomTypeDataEntity> getRoomType({
    required int id,
    int? page,
    int limit = DioClientService.limit,
  }) {
    return repository.getRoomType(id: id, page: page, limit: limit);
  }
}
