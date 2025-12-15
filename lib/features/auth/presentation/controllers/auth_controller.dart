import 'package:cozy_stay/core/utils/local_storage/local_storage.dart';
import 'package:cozy_stay/core/widgets/dialogs/error_dialog.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../core/utils/network/auth_service.dart';
import '../../../../core/widgets/dialogs/dialog_helper.dart';
import '../../domain/entities/auth_user_entity.dart';
import '../../domain/use_case/auth_use_case.dart';

class AuthController extends GetxController {
  final AuthUseCase _authUseCase;

  AuthController(this._authUseCase);

  var isLoading = false.obs;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();

  AuthUserEntity get userData => AuthUserEntity(
    username: nameController.text,
    email: emailController.text,
    password: passwordController.text,
    image: '',
  );

  void showLoading() {
    DialogHelper.showLoadingDialog(Get.overlayContext!);
  }

  void hideLoading() {
    Get.back();
  }

  // REGISTER
  Future<void> register({required AuthUserEntity userData}) async {
    try {
      isLoading(true);
      showLoading();
      final response = await _authUseCase.register(userData: userData);
      AuthService.to.login(response.accessToken);
    } catch (e) {
      showErrorDialog(Get.overlayContext!, e.toString());
    } finally {
      hideLoading();
      isLoading(false);
    }
  }

  // -------------------------------
  // LOGOUT //
  // -------------------------------
  Future<void> logout() async {
    try {
      showLoading();
      await _authUseCase.logout();
      AuthService.to.logout();
    } finally {
      hideLoading();
    }
  }

  // -------------------------------
  // SEND OTP LOGIN //
  // -------------------------------
  Future<bool> sendOtpLogin({required AuthUserEntity userData}) async {
    final response = await _authUseCase.sendOtpLogin(userData: userData);
    return response.success;
  }

  // -------------------------------
  // VERIFY OTP CODE VIA EMAIL //
  // -------------------------------
  Future<void> verifyOtp({required String email, required String otp}) async {
    try {
      final response = await _authUseCase.verifyOtp(email: email, otp: otp);
      AuthService.to.login(response.accessToken);
    } finally {
      return;
    }
  }
}
