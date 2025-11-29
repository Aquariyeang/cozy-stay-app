import 'package:cozy_stay/features/list_hotels/domain/repositories/list_hotel_repository.dart';

import '../../../../core/utils/entities/hotel_entity.dart';

class ListHotelUseCase {
  final ListHotelRepository repository;
  ListHotelUseCase({required this.repository});
  Future<List<HotelEntity>> getHotelsList(
    int id, {
    int page = 1,
    int limit = 10,
  }) {
    return repository.getHotelsList(id, page: page, limit: limit);
  }
}
