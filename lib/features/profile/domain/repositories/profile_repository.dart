import 'package:cozy_stay/core/utils/entities/user_entity.dart';

abstract class ProfileRepository {
  Future<UserEntity> getUserDetail();
}
