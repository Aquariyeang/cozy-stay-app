import 'package:cozy_stay/core/utils/network/dio.dart';
import 'package:cozy_stay/features/profile/data/data_source/profile_data_source.dart';
import 'package:cozy_stay/features/profile/data/repositories_impl/profile_repository_impl.dart';
import 'package:cozy_stay/features/profile/domain/use_case/profile_use_case.dart';
import 'package:cozy_stay/features/profile/presentation/controllers/profile_controller.dart';
import 'package:get/get.dart';

class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => ProfileController(
        ProfileUseCase(
          ProfileRepositoryImpl(
            ProfileDataSource(Get.find<DioClientService>()),
          ),
        ),
      ),
    );
  }
}
