class CarouselModel {
  bool? success;
  String? message;
  List<CarouselData>? data;

  CarouselModel({this.success, this.message, this.data});

  factory CarouselModel.fromJson(Map<String, dynamic> json) {
    return CarouselModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => CarouselData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data?.map((e) => e.toJson()).toList(),
    };
  }
}

class CarouselData {
  int? id;
  String? image;
  int? hotelId;
  int? isActive;
  String? createdAt;
  String? updatedAt;

  CarouselData({
    this.id,
    this.image,
    this.hotelId,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory CarouselData.fromJson(Map<String, dynamic> json) {
    return CarouselData(
      id: json['id'] as int?,
      image: json['image'] as String?,
      hotelId: json['hotel_id'] as int?,
      isActive: json['is_active'] as int?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image': image,
      'hotel_id': hotelId,
      'is_active': isActive,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
