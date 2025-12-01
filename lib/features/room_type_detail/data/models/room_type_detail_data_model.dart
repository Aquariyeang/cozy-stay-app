import 'package:cozy_stay/features/room_type_detail/data/models/room_type_detail_model.dart';

import '../../../../core/utils/models/image_data_model.dart';
import '../../domain/entities/room_type_detail_data_entity.dart';

class RoomTypeDetailDataModel extends RoomTypeDetailDataEntity {
  RoomTypeDetailDataModel({required super.data, required super.images});
  factory RoomTypeDetailDataModel.fromJson(Map<String, dynamic> json) {
    return RoomTypeDetailDataModel(
      data: RoomTypeDetailModel.fromJson(json['data']),
      images: ImageDataModel.fromJson(json['images']),
    );
  }
}
