import '../../../../core/utils/models/pagination_model.dart';
import '../../../../core/utils/models/room_type_model.dart';
import '../../domain/entities/hotel_detail_data_entity.dart';

class HotelDetailDataModel extends HotelDetailDataEntity {
  HotelDetailDataModel({required super.data, required super.pagination});

  factory HotelDetailDataModel.fromJson(Map<String, dynamic> json) {
    return HotelDetailDataModel(
      data: (json['data'] as List)
          .map((e) => RoomTypeModel.fromJson(e))
          .toList(),
      pagination: PaginationModel.fromJson(json['pagination']),
    );
  }
}
