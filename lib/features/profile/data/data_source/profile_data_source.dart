import 'package:cozy_stay/core/utils/constants/api_routes.dart';
import 'package:cozy_stay/core/utils/models/user_model.dart';
import 'package:cozy_stay/core/utils/network/dio.dart';
import 'package:cozy_stay/core/widgets/dialogs/error_dialog.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class ProfileDataSource {
  final DioClientService _dioClientService;
  ProfileDataSource(this._dioClientService);

  Future<UserModel> getUserDetail() async {
    try {
      final response = await _dioClientService.dio.get(ApiRoute.getUserDetail);
      return UserModel.fromJson(response.data['data']);
    } catch (e) {
      showErrorDialog(Get.context!, e.toString());
      throw Exception(e.toString());
    }
  }
}
