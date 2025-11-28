import 'package:cozy_stay/features/hotel_detail/domain/entities/room_type_data_entity.dart';

class RoomTypeResponseEntity {
  final bool success;
  final String message;
  final RoomTypeDataEntity data;

  RoomTypeResponseEntity({
    required this.success,
    required this.message,
    required this.data,
  });
}
