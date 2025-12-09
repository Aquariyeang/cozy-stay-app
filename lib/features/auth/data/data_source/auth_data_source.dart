import 'package:cozy_stay/core/utils/constants/api_routes.dart';
import 'package:cozy_stay/core/utils/models/user_model.dart';
import 'package:cozy_stay/core/utils/network/dio.dart';
import 'package:cozy_stay/core/widgets/dialogs/error_dialog.dart';
import 'package:cozy_stay/features/auth/data/models/auth_data_model.dart';
import 'package:cozy_stay/features/auth/data/models/auth_user_model.dart';
import 'package:cozy_stay/features/auth/domain/entities/auth_user_entity.dart';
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
}
