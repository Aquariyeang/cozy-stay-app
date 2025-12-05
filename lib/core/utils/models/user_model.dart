import 'package:cozy_stay/core/utils/entities/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({
    required super.id,
    required super.name,
    required super.email,
    super.profileImage,
    super.phoneNumber,
    required super.role,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json['id'],
    name: json['name'],
    email: json['email'],
    profileImage: json['profile_image'],
    phoneNumber: json['phone_number'],
    role: json['role'],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'profile_image': profileImage,
    'phone_number': phoneNumber,
    'role': role,
  };
}
