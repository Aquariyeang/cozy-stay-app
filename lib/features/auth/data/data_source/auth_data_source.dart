import 'dart:async';

import 'package:cozy_stay/core/utils/constants/api_routes.dart';
import 'package:cozy_stay/core/utils/models/response_model.dart';
import 'package:cozy_stay/core/utils/models/user_model.dart';
import 'package:cozy_stay/core/utils/network/dio.dart';
import 'package:cozy_stay/core/widgets/dialogs/dialog_helper.dart';
import 'package:cozy_stay/core/widgets/dialogs/error_dialog.dart';
import 'package:cozy_stay/features/auth/data/models/auth_data_model.dart';
import 'package:cozy_stay/features/auth/data/models/auth_user_model.dart';
import 'package:cozy_stay/features/auth/domain/entities/auth_user_entity.dart';
import 'package:cozy_stay/routes/routes.dart';
import 'package:dio/dio.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class AuthDataSource {
  final DioClientService _dioClientService;
  AuthDataSource(this._dioClientService);

  Future<AuthDataModel> register({required AuthUserModel userData}) async {
    try {
      final response = await _dioClientService.dio.post(
        ApiRoute.register,
        data: userData.toJson(),
      );
      print(response.data);
      return AuthDataModel.fromJson(response.data['data']);
    } catch (e) {
      showErrorDialog(Get.context!, e.toString());
      throw Exception(e);
    }
  }

  Future<ResponseModel> logout() async {
    try {
      final response = await _dioClientService.dio.post(ApiRoute.logout);
      print(response.data);
      return ResponseModel.fromJson(response.data);
    } catch (e) {
      showErrorDialog(Get.context!, e.toString());
      throw Exception(e.toString());
    }
  }

  Future<ResponseModel> sendOtpLogin({required AuthUserModel userData}) async {
    try {
      final response = await _dioClientService.dio.post(
        ApiRoute.sendOtpLogin,
        data: userData.toJson(),
      );
      final responseData = response.data;
      print(responseData);
      if (responseData['success'] != true) {
        showErrorDialog(
          Get.context!,
          response.data['message'] ?? "Login failed",
        );
      }
      return ResponseModel.fromJson(response.data);
    } catch (e) {
      showErrorDialog(Get.context!, e.toString());
      throw Exception(e.toString());
    }
  }

  Future<AuthDataModel> verifyOtp({
    required String email,
    required String otp,
  }) async {
    try {
      await Future.delayed(Duration(seconds: 2));
      final response = await _dioClientService.dio.post(
        ApiRoute.verifyOtp,
        data: {'email': email, 'otp': otp},
      );
      final responseData = response.data;
      if (responseData['success'] != true) {
        throw Exception(responseData['message']);
      }
      return AuthDataModel.fromJson(responseData['data']);
    } catch (e) {
      showErrorDialog(Get.context!, e.toString());
      throw Exception(e.toString());
    }
  }
}
