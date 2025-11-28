import 'package:cozy_stay/features/hotel_detail/domain/entities/room_type_entity.dart';

import '../../../../core/utils/entities/pagination_entity.dart';

class RoomTypeDataEntity {
  final List<RoomTypeEntity> data;
  final PaginationEntity pagination;

  RoomTypeDataEntity({required this.data, required this.pagination});
}
