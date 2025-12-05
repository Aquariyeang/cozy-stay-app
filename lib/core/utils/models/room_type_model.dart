import '../../../../core/utils/models/image_model.dart';
import '../entities/room_type_entity.dart';

class RoomTypeModel extends RoomTypeEntity {
  RoomTypeModel({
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
    super.ratingCount,
    required super.primaryImage,
  });

  factory RoomTypeModel.fromJson(Map<String, dynamic> json) {
    return RoomTypeModel(
      id: json['id'] ?? 0,
      categoryId: json['category_id'] ?? 0,
      hotelId: json['hotel_id'] ?? 0,
      name: json['name'] ?? '',
      unitPrice: json['unit_price'] != null
          ? double.parse(json['unit_price'])
          : 0,
      maxGuest: json['max_guest'] ?? 0,
      numberOfBeds: json['number_of_beds'] ?? 0,
      description: json['description'] ?? '',
      discountPercentage: json['discount_percentage'] != null
          ? json['discount_percentage'].toDouble()
          : 0.0,
      discountStartDate: json['discount_start_date'] ?? "",
      discountEndDate: json['discount_end_date'] ?? "",
      ratingCount: json['rating_count'] ?? 0,
      primaryImage: ImageModel.fromJson(json['primary_image'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'category_id': categoryId,
    'hotel_id': hotelId,
    'name': name,
    'unit_price': unitPrice,
    'max_guest': maxGuest,
    'number_of_beds': numberOfBeds,
    'description': description,
    'discount_percentage': discountPercentage,
    'discount_start_date': discountStartDate,
    'discount_end_date': discountEndDate,
    'rating_count': ratingCount,
    'primary_image': (primaryImage as ImageModel).toJson(),
  };
}
