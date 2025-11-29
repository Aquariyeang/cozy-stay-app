import '../../../../core/utils/entities/hotel_entity.dart';

abstract class ListHotelRepository {
  Future<List<HotelEntity>> getHotelsList(int id, {int page, int limit});
}
