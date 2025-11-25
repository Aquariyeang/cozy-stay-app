import 'package:cozy_stay/features/home/data/data_sources/home_data_source.dart';
import 'package:cozy_stay/features/home/data/repository_impl/home_repositories_impl.dart';
import 'package:cozy_stay/features/home/domain/usecases/home_use_cases.dart';
import 'package:cozy_stay/features/home/presentation/controllers/category_controller.dart';
import 'package:cozy_stay/features/home/presentation/controllers/province_controller.dart';
import 'package:get/get.dart';

import '../../features/home/presentation/controllers/carousel_controller.dart';
import '../utils/network/dio.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    final dioService = Get.find<DioClientService>();
    final useCase = HomeUseCase(
      HomeRepositoryImpl(HomeDataSource(dioClientService: dioService)),
    );
    Get.lazyPut(() => MCarouselController(useCase: useCase), fenix: true);
    Get.lazyPut(() => CategoryController(useCase: useCase), fenix: true);
    Get.lazyPut(() => ProvinceController(useCase: useCase), fenix: true);
  }
}
