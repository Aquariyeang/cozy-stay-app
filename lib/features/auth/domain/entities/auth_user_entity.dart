import 'package:cozy_stay/features/auth/data/models/auth_user_model.dart';

class AuthUserEntity {
  String username;
  String email;
  String password;
  String image;
  AuthUserEntity({
    required this.username,
    required this.email,
    required this.password,
    required this.image,
  });

  AuthUserModel toModel() {
    return AuthUserModel(
      username: username,
      email: email,
      password: password,
      image: image,
    );
  }
}
