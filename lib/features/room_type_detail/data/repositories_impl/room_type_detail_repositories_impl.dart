import 'package:cozy_stay/features/room_type_detail/data/data_sources/room_type_detail_data_source.dart';
import 'package:cozy_stay/features/room_type_detail/domain/entities/room_type_detail_data_entity.dart';

import '../../domain/repositories/room_type_detail_repositories.dart';

class RoomTypeDetailRepositoryImpl implements RoomTypeDetailRepository {
  final RoomTypeDetailDataSource _dataSource;
  RoomTypeDetailRepositoryImpl(this._dataSource);

  @override
  Future<RoomTypeDetailDataEntity> getRoomTypeDetail({required int id}) async {
    final entity = await _dataSource.getRoomTypeDetail(id: id);
    return entity;
  }
}
