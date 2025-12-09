import 'package:cozy_stay/features/auth/data/data_source/auth_data_source.dart';
import 'package:cozy_stay/features/auth/domain/entities/auth_data_entity.dart';
import 'package:cozy_stay/features/auth/domain/entities/auth_user_entity.dart';
import 'package:cozy_stay/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthDataSource _authDataSource;
  AuthRepositoryImpl(this._authDataSource);
  @override
  @override
  Future<AuthDataEntity> register({required AuthUserEntity userData}) async {
    final response = await _authDataSource.register(
      userData: userData.toModel(),
    );
    return response;
  }

  @override
  Future<AuthDataEntity> login({required AuthUserEntity userData}) {
    // TODO: implement login
    throw UnimplementedError();
  }
}
