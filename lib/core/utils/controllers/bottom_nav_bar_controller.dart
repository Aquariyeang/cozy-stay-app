import 'package:get/get.dart';

class BottomNavBarController extends GetxController {
  RxBool isShow = true.obs;

  void hideBottomNavBar() {
    isShow.value = false;
  }

  void showBottomNavBar() {
    isShow.value = true;
  }
}
