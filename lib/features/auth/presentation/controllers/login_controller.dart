import 'package:cozy_stay/core/utils/entities/user_entity.dart';
import 'package:cozy_stay/features/auth/domain/entities/auth_data_entity.dart';
import 'package:cozy_stay/features/auth/domain/use_case/auth_use_case.dart';
import 'package:dio/dio.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class LoginController extends GetxController {
  AuthUseCase _authUseCase;
  LoginController(this._authUseCase);
  late final AuthDataEntity user;
}
