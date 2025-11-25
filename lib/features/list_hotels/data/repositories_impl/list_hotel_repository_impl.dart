import 'package:cozy_stay/features/list_hotels/data/data_source/list_hotels_data_source.dart';
import 'package:cozy_stay/features/list_hotels/domain/entities/hotel_enity.dart';
import 'package:cozy_stay/features/list_hotels/domain/repositories/list_hotel_repository.dart';

class ListHotelRepositoryImpl implements ListHotelRepository {
  final ListHotelsDataSource listHotelsDataSource;
  ListHotelRepositoryImpl({required this.listHotelsDataSource});
  @override
  Future<List<HotelEntity>> getHotelsList(
    int id, {
    int page = 1,
    int limit = 10,
  }) {
    return listHotelsDataSource.getHotelsList(id, page: page, limit: limit);
  }
}
