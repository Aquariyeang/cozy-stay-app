import 'package:cozy_stay/core/utils/entities/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({
    required super.id,
    required super.name,
    required super.email,
    required super.profileImage,
    super.phoneNumber,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json['id'],
    name: json['name'],
    email: json['email'],
    profileImage: json['profile_image'] != null ? json['profile_image'] : '',
    phoneNumber: json['phone_number'] != null ? json['phone_number'] : '',
  );
}
