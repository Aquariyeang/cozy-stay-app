import 'package:cozy_stay/core/utils/entities/user_entity.dart';
import 'package:cozy_stay/core/utils/network/auth_service.dart';
import 'package:cozy_stay/features/profile/domain/use_case/profile_use_case.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  final ProfileUseCase _profileUseCase;
  ProfileController(this._profileUseCase);
  Rx<UserEntity> userEntity = UserEntity(
    id: 0,
    name: '',
    email: '',
    profileImage: '',
  ).obs;
  RxBool isLoading = true.obs;
  Future<void> getUserDetail() async {
    final response = await _profileUseCase.getUserDetail();
    userEntity.value = response;
  }

  @override
  void onReady() {
    if (AuthService.to.isAuth) getUserDetail();
    super.onReady();
  }
}
