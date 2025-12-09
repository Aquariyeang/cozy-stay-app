import 'package:cozy_stay/features/auth/domain/entities/auth_user_entity.dart';

class AuthDataEntity {
  AuthUserEntity user;
  String accessToken;

  AuthDataEntity({required this.user, required this.accessToken});
}
