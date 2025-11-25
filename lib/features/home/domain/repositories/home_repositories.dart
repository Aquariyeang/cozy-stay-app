import 'package:cozy_stay/features/home/domain/entities/carousel_entity.dart';
import 'package:cozy_stay/features/home/domain/entities/category_entity.dart';

import '../entities/province_entity.dart';

abstract class HomeRepository {
  Future<List<CarouselEntity>> getCarousel();
  Future<List<CategoryEntity>> getCategoryList();
  Future<List<ProvinceEntity>> getProvincesList({int page, int limit});
}
