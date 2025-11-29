import '../../../../core/utils/entities/hotel_entity.dart';
import '../../../../core/utils/entities/pagination_entity.dart';

class HotelDataEntity {
  final List<HotelEntity> hotels;
  final PaginationEntity pagination;
  HotelDataEntity({required this.hotels, required this.pagination});
}
