import 'package:cozy_stay/core/utils/entities/image_data_entity.dart';

import '../../../../core/utils/entities/amenity_entity.dart';
import '../../../../core/utils/entities/hotel_entity.dart';

class RoomTypeDetailEntity {
  final int id;
  final int categoryId;
  final int hotelId;
  final String name;
  final double unitPrice;
  final int maxGuest;
  final int numberOfBeds;
  final String description;
  final double discountPercentage;
  final String? discountStartDate;
  final String? discountEndDate;
  final List<AmenityEntity> amenities;
  final HotelEntity hotel;
  RoomTypeDetailEntity({
    required this.id,
    required this.categoryId,
    required this.hotelId,
    required this.name,
    required this.unitPrice,
    required this.maxGuest,
    required this.numberOfBeds,
    required this.description,
    required this.discountPercentage,
    this.discountStartDate,
    this.discountEndDate,
    required this.amenities,
    required this.hotel,
  });
  RoomTypeDetailEntity.empty()
    : id = 0,
      categoryId = 0,
      hotelId = 0,
      name = '',
      unitPrice = 0.0,
      maxGuest = 0,
      numberOfBeds = 0,
      description = '',
      discountPercentage = 0.0,
      discountStartDate = null,
      discountEndDate = null,
      amenities = [],
      hotel = HotelEntity.empty();
}
