import 'package:cozy_stay/features/list_hotels/domain/entities/hotel_enity.dart';

abstract class ListHotelRepository {
  Future<List<HotelEntity>> getHotelsList(int id, {int page, int limit});
}
