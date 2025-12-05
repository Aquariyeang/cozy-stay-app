class UserEntity {
  final int id;
  final String name;
  final String email;
  final String? profileImage;
  final String? phoneNumber;
  final String role;

  UserEntity({
    required this.id,
    required this.name,
    required this.email,
    this.profileImage,
    this.phoneNumber,
    required this.role,
  });
}
