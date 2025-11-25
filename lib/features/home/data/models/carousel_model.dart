import 'package:cozy_stay/features/home/domain/entities/carousel_entity.dart';

class CarouselModel extends CarouselEntity {
  CarouselModel({
    required super.id,
    required super.image,
    required super.hotelId,
  });

  factory CarouselModel.fromJson(Map<String, dynamic> json) {
    return CarouselModel(
      id: json['id'] ?? 0,
      image: json['image'] ?? '',
      hotelId: json['hotel_id'].toString(),
    );
  }
}
