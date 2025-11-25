import '../../../../core/utils/models/pagination_model.dart';
import '../../domain/entities/province_entity.dart';

class ProvinceDataModel extends ProvinceDataEntity {
  ProvinceDataModel({required super.provinces, required super.pagination});
  factory ProvinceDataModel.fromJson(Map<String, dynamic> json) {
    final provinceList = (json['data'] as List)
        .map((item) => ProvinceModel.fromJson(item))
        .toList();

    final pagination = PaginationModel.fromJson(json['pagination']);

    return ProvinceDataModel(provinces: provinceList, pagination: pagination);
  }
}

class ProvinceModel extends ProvinceEntity {
  ProvinceModel({required super.id, required super.name, required super.image});

  factory ProvinceModel.fromJson(Map<String, dynamic> json) {
    return ProvinceModel(
      id: json['id'],
      name: json['name'],
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'image': image};
  }
}
