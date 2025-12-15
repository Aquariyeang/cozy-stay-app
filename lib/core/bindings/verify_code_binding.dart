import 'package:cozy_stay/features/auth/presentation/controllers/verify_code_controller.dart';
import 'package:get/get.dart';

class VerifyCodeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => VerifyCodeController(), fenix: true);
  }
}
