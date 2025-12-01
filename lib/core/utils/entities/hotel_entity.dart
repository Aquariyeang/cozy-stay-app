import 'package:cozy_stay/core/utils/entities/image_entity.dart';

class HotelEntity {
  final int id;
  final String name;
  final String address;
  final String phoneNumber;
  final String latitude;
  final String longitude;
  final int provinceId;
  final int userId;
  final String? description;
  final List<ImageEntity> hotelImages;
  HotelEntity({
    required this.id,
    required this.name,
    required this.address,
    required this.phoneNumber,
    required this.latitude,
    required this.longitude,
    required this.provinceId,
    required this.userId,
    this.description,
    required this.hotelImages,
  });
  HotelEntity.empty()
    : id = 0,
      name = '',
      address = '',
      phoneNumber = '',
      latitude = '0.0',
      longitude = '0.0',
      provinceId = 0,
      userId = 0,
      description = null,
      hotelImages = [];
}
