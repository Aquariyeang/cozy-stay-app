import 'package:cozy_stay/features/booking_history/presentation/controllers/booking_history_controller.dart';
import 'package:cozy_stay/features/profile/presentation/controllers/profile_controller.dart';
import 'package:get/get.dart';
import 'package:cozy_stay/core/utils/local_storage/local_storage.dart';
import '../constants/navigation_id.dart';

class AuthService extends GetxService {
  static AuthService get to => Get.find<AuthService>();

  final isLoggedIn = false.obs;
  final localStorage = MyLocalStorage();

  bool get isAuth => isLoggedIn.value;

  @override
  void onInit() {
    super.onInit();
    final token = localStorage.readData('token');
    print("IN Auth service : $token");

    if (token == null || token.toString().trim().isEmpty) {
      isLoggedIn.value = false;
    } else {
      isLoggedIn.value = true;
    }
  }

  void login(String token) {
    localStorage.saveData('token', token);
    Get.find<ProfileController>().getUserDetail();
    Get.find<BookingHistoryController>().getBookingHistory();
    isLoggedIn.value = true;
  }

  void logout() {
    localStorage.removeData('token');
    Get.nestedKey(
      MyNavIDs.home,
    )?.currentState?.popUntil((route) => route.isFirst);
    Get.nestedKey(
      MyNavIDs.booking,
    )?.currentState?.popUntil((route) => route.isFirst);
    Get.nestedKey(
      MyNavIDs.profile,
    )?.currentState?.popUntil((route) => route.isFirst);
    isLoggedIn.value = false;
  }
}
