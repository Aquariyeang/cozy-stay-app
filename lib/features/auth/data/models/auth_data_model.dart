import 'package:cozy_stay/core/utils/models/user_model.dart';
import 'package:cozy_stay/features/auth/data/models/auth_user_model.dart';
import 'package:cozy_stay/features/auth/domain/entities/auth_data_entity.dart';

class AuthDataModel extends AuthDataEntity {
  AuthDataModel({required super.user, required super.accessToken});
  factory AuthDataModel.fromJson(Map<String, dynamic> json) {
    return AuthDataModel(
      user: AuthUserModel.fromJson(json['user']),
      accessToken: json['access_token'] ?? "",
    );
  }
}
