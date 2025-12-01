import 'package:cozy_stay/features/room_type_detail/domain/entities/room_type_detail_entity.dart';

import '../../../../core/utils/entities/image_data_entity.dart';

class RoomTypeDetailDataEntity {
  final RoomTypeDetailEntity data;
  final ImageDataEntity images;
  RoomTypeDetailDataEntity({required this.data, required this.images});
  RoomTypeDetailDataEntity.empty()
    : data = RoomTypeDetailEntity.empty(),
      images = ImageDataEntity.empty();
}
