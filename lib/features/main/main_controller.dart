import 'package:cozy_stay/routes/booking_routes.dart';
import 'package:cozy_stay/routes/home_routes.dart';
import 'package:cozy_stay/routes/profile_routes.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import '../profile/presentation/page/profile_page.dart';
import '../save/save_screen.dart';

class MainController extends GetxController {
  var selectedIndex = 0.obs;
  var screens = [HomeRoutes(), BookingRoutes(), SaveScreen(), ProfileRoute()];
  void onTap(value) {
    selectedIndex.value = value;
  }
}
