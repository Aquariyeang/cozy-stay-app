import 'package:cozy_stay/core/utils/network/dio.dart';
import 'package:cozy_stay/features/auth/data/data_source/auth_data_source.dart';
import 'package:cozy_stay/features/auth/data/repositories_impl/auth_repository_impl.dart';
import 'package:cozy_stay/features/auth/domain/use_case/auth_use_case.dart';
import 'package:cozy_stay/features/auth/presentation/controllers/auth_controller.dart';
import 'package:cozy_stay/features/auth/presentation/controllers/verify_code_controller.dart';
import 'package:get/get.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => AuthController(
        AuthUseCase(
          AuthRepositoryImpl(AuthDataSource(Get.find<DioClientService>())),
        ),
      ),
    );
  }
}
