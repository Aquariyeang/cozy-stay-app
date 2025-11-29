import '../../../../core/utils/models/hotel_model.dart';
import '../../../../core/utils/models/pagination_model.dart';
import '../../domain/entities/hotel_data_entity.dart';

class HotelDataModel extends HotelDataEntity {
  HotelDataModel({required super.hotels, required super.pagination});
  factory HotelDataModel.fromJson(Map<String, dynamic> json) {
    final dataList = json['data'] as List<dynamic>;
    final hotels = dataList.map((e) => HotelModel.fromJson(e)).toList();
    final pagination = PaginationModel.fromJson(json['pagination']);
    return HotelDataModel(hotels: hotels, pagination: pagination);
  }
}
