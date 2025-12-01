// room_type_entity.dart
import '../../../../core/utils/entities/image_entity.dart';

class RoomTypeEntity {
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
  final int? ratingCount;
  final ImageEntity primaryImage;
  RoomTypeEntity({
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
    this.ratingCount,
    required this.primaryImage,
  });
}
