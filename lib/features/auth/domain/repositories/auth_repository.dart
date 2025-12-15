import 'package:cozy_stay/core/utils/entities/response_entity.dart';
import 'package:cozy_stay/core/utils/entities/user_entity.dart';
import 'package:cozy_stay/features/auth/domain/entities/auth_data_entity.dart';
import 'package:cozy_stay/features/auth/domain/entities/auth_user_entity.dart';
import 'package:dio/dio.dart';

abstract class AuthRepository {
  Future<AuthDataEntity> register({required AuthUserEntity userData});
  Future<ResponseEntity> logout();
  Future<ResponseEntity> sendOtpLogin({required AuthUserEntity userData});
  Future<AuthDataEntity> verifyOtp({
    required String email,
    required String otp,
  });
}
