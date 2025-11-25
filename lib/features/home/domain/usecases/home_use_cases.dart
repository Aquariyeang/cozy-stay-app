import 'package:cozy_stay/features/home/domain/entities/category_entity.dart';
import 'package:cozy_stay/features/home/domain/repositories/home_repositories.dart';

import '../entities/carousel_entity.dart';
import '../entities/province_entity.dart';

class HomeUseCase {
  final HomeRepository _homeRepository;
  HomeUseCase(this._homeRepository);

  Future<List<CarouselEntity>> getCarousel() {
    return _homeRepository.getCarousel();
  }

  Future<List<CategoryEntity>> getCategoriesList() {
    return _homeRepository.getCategoryList();
  }

  Future<List<ProvinceEntity>> getProvincesList({
    int page = 1,
    int limit = 10,
  }) {
    return _homeRepository.getProvincesList(page: page, limit: limit);
  }
}
