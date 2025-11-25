import '../../domain/entities/hotel_image_entity.dart';

class HotelImageModel extends HotelImageEntity {
  HotelImageModel({
    required super.id,
    required super.hotelId,
    required super.imageUrl,
    required super.imageType,
  });

  factory HotelImageModel.fromJson(Map<String, dynamic> json) {
    return HotelImageModel(
      id: json['id'],
      hotelId: json['hotel_id'],
      imageUrl: json['image_url'],
      imageType: json['image_type'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'hotel_id': hotelId,
    'image_url': imageUrl,
    'image_type': imageType,
  };
}
