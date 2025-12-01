import '../entities/amenity_entity.dart';

class AmenityModel extends AmenityEntity {
  AmenityModel({required super.id, required super.name, required super.icon});

  // Factory constructor to create from JSON
  factory AmenityModel.fromJson(Map<String, dynamic> json) {
    return AmenityModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      icon: json['icon'] ?? '',
    );
  }

  // Convert model back to JSON
  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'icon': icon};
  }
}
