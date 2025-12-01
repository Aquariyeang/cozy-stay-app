import 'package:cozy_stay/features/room_type_detail/domain/entities/room_type_detail_data_entity.dart';
import 'package:cozy_stay/features/room_type_detail/domain/entities/room_type_detail_entity.dart';
import 'package:cozy_stay/features/room_type_detail/domain/repositories/room_type_detail_repositories.dart';

class RoomTypeDetailUseCase {
  final RoomTypeDetailRepository _repository;
  RoomTypeDetailUseCase(this._repository);

  Future<RoomTypeDetailDataEntity> getRoomTypeDetail({required int id}) async {
    return await _repository.getRoomTypeDetail(id: id);
  }
}
