import 'package:cozy_stay/features/room_type_detail/data/data_sources/room_type_detail_data_source.dart';
import 'package:cozy_stay/features/room_type_detail/domain/entities/room_type_detail_data_entity.dart';
import 'package:cozy_stay/features/room_type_detail/domain/entities/room_type_detail_entity.dart';

abstract class RoomTypeDetailRepository {
  Future<RoomTypeDetailDataEntity> getRoomTypeDetail({required int id});
}
