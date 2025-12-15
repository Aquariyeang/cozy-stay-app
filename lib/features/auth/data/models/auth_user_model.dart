import 'package:cozy_stay/features/auth/domain/entities/auth_user_entity.dart';

class AuthUserModel extends AuthUserEntity {
  AuthUserModel({
    required super.username,
    required super.email,
    required super.password,
    required super.image,
  });

  factory AuthUserModel.fromJson(Map<String, dynamic> json) {
    return AuthUserModel(
      username: json['name'],
      email: json['email'],
      password: "",
      image: json['profile_image'] != null ? json['profile_image'] : "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': username,
      'email': email,
      'password': password,
      'profile_image': image,
    };
  }
}
