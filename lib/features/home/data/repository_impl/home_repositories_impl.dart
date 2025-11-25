import 'package:cozy_stay/features/home/domain/entities/carousel_entity.dart';
import 'package:cozy_stay/features/home/domain/entities/category_entity.dart';
import 'package:cozy_stay/features/home/domain/entities/province_entity.dart';
import 'package:cozy_stay/features/home/domain/repositories/home_repositories.dart';

import '../data_sources/home_data_source.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeDataSource _homeDataSource;
  HomeRepositoryImpl(this._homeDataSource);

  @override
  Future<List<CarouselEntity>> getCarousel() {
    return _homeDataSource.getCarousel();
  }

  @override
  Future<List<ProvinceEntity>> getProvincesList({
    int page = 1,
    int limit = 10,
  }) {
    return _homeDataSource.getProvincesList(page: page, limit: limit);
  }

  @override
  Future<List<CategoryEntity>> getCategoryList() {
    return _homeDataSource.getCategoryList();
  }
}
