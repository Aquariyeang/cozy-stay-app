import '../models/user_model.dart';

class UserEntity {
  final int id;
  final String name;
  final String email;
  final String profileImage;
  final String? phoneNumber;

  UserEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.profileImage,
    this.phoneNumber,
  });
}
