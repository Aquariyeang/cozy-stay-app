import 'package:cozy_stay/features/hotel_detail/data/model/room_type_model.dart';

import '../../../../core/utils/models/pagination_model.dart';
import '../../domain/entities/room_type_data_entity.dart';

class RoomTypeDataModel extends RoomTypeDataEntity {
  RoomTypeDataModel({required super.data, required super.pagination});

  factory RoomTypeDataModel.fromJson(Map<String, dynamic> json) {
    return RoomTypeDataModel(
      data: (json['data'] as List)
          .map((e) => RoomTypeModel.fromJson(e))
          .toList(),
      pagination: PaginationModel.fromJson(json['pagination']),
    );
  }
}
