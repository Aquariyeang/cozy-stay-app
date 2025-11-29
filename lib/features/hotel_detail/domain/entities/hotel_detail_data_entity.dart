import '../../../../core/utils/entities/pagination_entity.dart';
import '../../../../core/utils/entities/room_type_entity.dart';

class HotelDetailDataEntity {
  final List<RoomTypeEntity> data;
  final PaginationEntity pagination;
  HotelDetailDataEntity({required this.data, required this.pagination});
}
