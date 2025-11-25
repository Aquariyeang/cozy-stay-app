import 'package:cozy_stay/features/list_hotels/domain/entities/hotel_data_entity.dart';

import '../../domain/entities/hotel_enity.dart';
import 'hotel_image_model.dart';

class HotelModel extends HotelEntity {
  HotelModel({
    required super.id,
    required super.name,
    required super.address,
    required super.phoneNumber,
    required super.latitude,
    required super.longitude,
    required super.provinceId,
    required super.userId,
    required super.hotelImages,
    super.description,
  });

  factory HotelModel.fromJson(Map<String, dynamic> json) {
    return HotelModel(
      id: json['id'],
      name: json['name'],
      address: json['address'],
      phoneNumber: json['phone_number'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      provinceId: json['province_id'],
      userId: json['user_id'],
      description: json['description'],
      hotelImages:
          (json['hotel_images'] as List<dynamic>?)
              ?.map((e) => HotelImageModel.fromJson(e))
              .toList() ??
          [],
    );
  }
}
