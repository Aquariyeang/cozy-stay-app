class ProvinceModel {
  bool success;
  String message;
  List<ProvinceData> data;

  ProvinceModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ProvinceModel.fromJson(Map<String, dynamic> json) {
    return ProvinceModel(
      success: json['success'].toString().toLowerCase() == 'true',
      message: json['message'] ?? '',
      data:
          (json['data'] as List<dynamic>?)
              ?.map((e) => ProvinceData.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data.map((e) => e.toJson()).toList(),
    };
  }
}

class ProvinceData {
  int id;
  String name;
  String image;

  ProvinceData({required this.id, required this.name, required this.image});

  factory ProvinceData.fromJson(Map<String, dynamic> json) {
    return ProvinceData(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      image: json['image'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'image': image};
  }
}
