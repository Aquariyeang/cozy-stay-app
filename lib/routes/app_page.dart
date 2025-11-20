import 'package:cozy_stay/routes/routes.dart';
import 'package:get/get.dart';
import '../features/booking/booking_screen.dart';
import '../features/home/presentation/screen/home_screen.dart';
import '../features/list_hotels/controllers/list_hotel_binding.dart';
import '../features/list_hotels/presentation/screen/list_hotel_screen.dart';
import '../features/main/main_binding.dart';
import '../features/main/main_screen.dart';
import '../features/profile/profile_screen.dart';
import '../features/save/save_screen.dart';

class AppPage {
  static List<GetPage> pages = [
    GetPage(
      name: MyRoute.main,
      page: () => MainScreen(),
      binding: MainBinding(),
    ),
    GetPage(name: MyRoute.home, page: () => HomeScreen()),
    GetPage(name: MyRoute.booking, page: () => BookingScreen()),
    GetPage(name: MyRoute.save, page: () => SaveScreen()),
    GetPage(name: MyRoute.profile, page: () => ProfileScreen()),
    GetPage(
      name: MyRoute.listHotel,
      page: () => ListHotelScreen(),
      binding: ListHotelBinding(),
    ),
  ];
}
