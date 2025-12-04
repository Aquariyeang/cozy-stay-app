import 'package:cozy_stay/features/booking_history/presentation/controllers/booking_history_controller.dart';
import 'package:cozy_stay/features/home/presentation/page/home_page.dart';
import 'package:cozy_stay/routes/booking_routes.dart';
import 'package:cozy_stay/routes/home_routes.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import '../../core/utils/network/dio.dart';
import '../booking_history/data/data_source/booking_history_data_source.dart';
import '../booking_history/data/repositories_impl/booking_history_repository_impl.dart';
import '../booking_history/domain/use_case/booking_history_use_case.dart';
import '../profile/profile_screen.dart';
import '../save/save_screen.dart';

class MainController extends GetxController {
  var selectedIndex = 0.obs;
  final bookingHistoryController = Get.put(
    BookingHistoryController(
      BookingHistoryUseCase(
        BookingHistoryRepositoryImpl(
          BookingHistoryDataSource(Get.find<DioClientService>()),
        ),
      ),
    ),
  );
  var screens = [HomeRoutes(), BookingRoutes(), SaveScreen(), ProfileScreen()];
  void onTap(value) {
    selectedIndex.value = value;
    if (value == 1) {
      print("Calling history");
      bookingHistoryController.getBookingHistory();
    }
  }
}
