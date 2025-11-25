import '../../../../core/utils/entities/pagination_entity.dart';
import 'hotel_enity.dart';

class HotelDataEntity {
  final List<HotelEntity> hotels;
  final PaginationEntity pagination;
  HotelDataEntity({required this.hotels, required this.pagination});
}
