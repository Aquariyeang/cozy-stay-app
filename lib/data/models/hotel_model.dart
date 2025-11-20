class HotelModel {
  bool? success;
  String? message;
  List<HotelData>? data;

  HotelModel({this.success, this.message, this.data});

  factory HotelModel.fromJson(Map<String, dynamic> json) {
    return HotelModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null
          ? List<HotelData>.from(json['data'].map((x) => HotelData.fromJson(x)))
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'success': success,
    'message': message,
    'data': data?.map((x) => x.toJson()).toList(),
  };
}

class HotelData {
  int? id;
  String? name;
  String? address;
  String? location;
  String? phoneNumber;
  String? latitude;
  String? longitude;
  int? provinceId;
  int? userId;
  String? hotelImage;
  String? description;

  HotelData({
    this.id,
    this.name,
    this.address,
    this.location,
    this.phoneNumber,
    this.latitude,
    this.longitude,
    this.provinceId,
    this.userId,
    this.hotelImage,
    this.description,
  });

  factory HotelData.fromJson(Map<String, dynamic> json) {
    return HotelData(
      id: json['id'],
      name: json['name'],
      address: json['address'],
      location: json['location'],
      phoneNumber: json['phone_number'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      provinceId: json['province_id'],
      userId: json['user_id'],
      hotelImage: json['hotel_image'],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'address': address,
    'location': location,
    'phone_number': phoneNumber,
    'latitude': latitude,
    'longitude': longitude,
    'province_id': provinceId,
    'user_id': userId,
    'hotel_image': hotelImage,
    'description': description,
  };
}
