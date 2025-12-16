import 'package:cozy_stay/core/utils/network/dio.dart';
import 'package:cozy_stay/features/bakong/data/data_source/bakong_data_source.dart';
import 'package:cozy_stay/features/bakong/data/repositories_impl/bakong_repository_impl.dart';
import 'package:cozy_stay/features/bakong/domains/use_case/bakong_use_case.dart';
import 'package:cozy_stay/features/bakong/presentation/controllers/bakong_controller.dart';
import 'package:get/get.dart';

class BakongBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => BakongController(
        BakongUseCase(
          BakongRepositoryImpl(BakongDataSource(Get.find<DioClientService>())),
        ),
      ),
    );
  }
}
