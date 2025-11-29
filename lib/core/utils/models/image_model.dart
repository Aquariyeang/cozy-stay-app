import '../entities/image_entity.dart';

class ImageModel extends ImageEntity {
  ImageModel({
    required super.id,
    required super.roomTypeId,
    required super.imageUrl,
    required super.imageType,
  });

  factory ImageModel.fromJson(Map<String, dynamic> json) => ImageModel(
    id: json['id'] ?? 0,
    roomTypeId: json['room_type_id'] ?? 0,
    imageUrl: json['image_url'] ?? '',
    imageType: json['image_type'] ?? '',
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'room_type_id': roomTypeId,
    'image_url': imageUrl,
    'image_type': imageType,
  };
}
