import 'package:cozy_stay/core/utils/entities/user_entity.dart';

import '../../domain/repositories/profile_repository.dart';
import '../data_source/profile_data_source.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileDataSource _profileDataSource;
  ProfileRepositoryImpl(this._profileDataSource);
  @override
  Future<UserEntity> getUserDetail() async {
    final response = await _profileDataSource.getUserDetail();
    return response;
  }
}
