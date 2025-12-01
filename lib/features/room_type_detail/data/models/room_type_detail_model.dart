import '../../../../core/utils/models/amenity_model.dart';
import '../../../../core/utils/models/hotel_model.dart';
import '../../../../core/utils/models/image_data_model.dart';
import '../../domain/entities/room_type_detail_entity.dart';

class RoomTypeDetailModel extends RoomTypeDetailEntity {
  RoomTypeDetailModel({
    required super.id,
    required super.categoryId,
    required super.hotelId,
    required super.name,
    required super.unitPrice,
    required super.maxGuest,
    required super.numberOfBeds,
    required super.description,
    required super.discountPercentage,
    super.discountStartDate,
    super.discountEndDate,
    required super.amenities,
    required super.hotel,
  });

  factory RoomTypeDetailModel.fromJson(Map<String, dynamic> json) {
    return RoomTypeDetailModel(
      id: json['id'] ?? 0,
      categoryId: json['category_id'] ?? 0,
      hotelId: json['hotel_id'] ?? 0,
      name: json['name'] ?? '',
      unitPrice: double.parse(json['unit_price']),
      maxGuest: json['max_guest'] ?? 0,
      numberOfBeds: json['number_of_beds'] ?? 0,
      description: json['description'] ?? '',
      discountPercentage:
          double.tryParse(json['discount_percentage'].toString()) ?? 0.0,
      discountStartDate: json['discount_start_date'],
      discountEndDate: json['discount_end_date'],
      amenities: json['amenities'] != null
          ? List<AmenityModel>.from(
              (json['amenities'] as List).map((x) => AmenityModel.fromJson(x)),
            )
          : [],
      hotel: HotelModel.fromJson(json['hotel']),
    );
  }
}
