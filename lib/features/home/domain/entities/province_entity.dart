import 'package:cozy_stay/core/utils/entities/pagination_entity.dart';

class ProvinceDataEntity {
  final List<ProvinceEntity> provinces;
  final PaginationEntity pagination;

  ProvinceDataEntity({required this.provinces, required this.pagination});
}

class ProvinceEntity {
  final int id;
  final String name;
  final String image;

  ProvinceEntity({required this.id, required this.name, required this.image});
}
