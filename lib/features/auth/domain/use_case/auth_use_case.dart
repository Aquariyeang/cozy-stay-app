import 'package:cozy_stay/core/utils/entities/response_entity.dart';
import 'package:cozy_stay/core/utils/entities/user_entity.dart';
import 'package:cozy_stay/features/auth/domain/entities/auth_data_entity.dart';
import 'package:cozy_stay/features/auth/domain/entities/auth_user_entity.dart';
import 'package:cozy_stay/features/auth/domain/repositories/auth_repository.dart';
import 'package:dio/dio.dart';

class AuthUseCase {
  final AuthRepository _repository;
  AuthUseCase(this._repository);

  Future<AuthDataEntity> register({required AuthUserEntity userData}) async {
    return await _repository.register(userData: userData);
  }

  Future<ResponseEntity> logout() async {
    return await _repository.logout();
  }

  Future<ResponseEntity> sendOtpLogin({
    required AuthUserEntity userData,
  }) async {
    return await _repository.sendOtpLogin(userData: userData.toModel());
  }

  Future<AuthDataEntity> verifyOtp({
    required String email,
    required String otp,
  }) async {
    return await _repository.verifyOtp(email: email, otp: otp);
  }
}
