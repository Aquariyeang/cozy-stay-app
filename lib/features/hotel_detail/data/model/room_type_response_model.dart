import 'package:cozy_stay/features/hotel_detail/data/model/room_type_data_model.dart';
import '../../domain/entities/room_type_response_entity.dart';

class RoomTypeResponseModel extends RoomTypeResponseEntity {
  RoomTypeResponseModel({
    required super.success,
    required super.message,
    required super.data,
  });

  factory RoomTypeResponseModel.fromJson(Map<String, dynamic> json) {
    return RoomTypeResponseModel(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: RoomTypeDataModel.fromJson(json['data'] ?? {}),
    );
  }
}
