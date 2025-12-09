import 'package:cozy_stay/core/utils/network/auth_service.dart';
import 'package:cozy_stay/core/widgets/dialogs/dialog_helper.dart';
import 'package:cozy_stay/features/auth/domain/entities/auth_user_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../../../core/utils/local_storage/local_storage.dart';
import '../../domain/entities/auth_data_entity.dart';
import '../../domain/use_case/auth_use_case.dart';

class RegisterController extends GetxController {
  AuthUseCase _authUseCase;
  RegisterController(this._authUseCase);
  late final AuthDataEntity user;
  final localStorage = MyLocalStorage();
  RxBool isLoading = false.obs;
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();

  AuthUserEntity get userData {
    return AuthUserEntity(
      email: emailController.text.trim(),
      password: passwordController.text,
      username: nameController.text.trim(),
    );
  }

  Future<void> register({required AuthUserEntity userData}) async {
    DialogHelper.showLoadingDialog(Get.context!);
    await Future.delayed(Duration(seconds: 4));
    final response = await _authUseCase.register(userData: userData);
    AuthService.to.login(response.accessToken);
    user = response;
    Get.back();
  }
}
