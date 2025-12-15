import 'package:cozy_stay/core/utils/entities/user_entity.dart';
import 'package:cozy_stay/features/profile/domain/repositories/profile_repository.dart';

class ProfileUseCase {
  final ProfileRepository _repository;
  ProfileUseCase(this._repository);
  Future<UserEntity> getUserDetail() async {
    return await _repository.getUserDetail();
  }
}
