import 'package:cozy_stay/features/main/booking/booking_screen.dart';
import 'package:cozy_stay/features/main/home/home_screen.dart';
import 'package:cozy_stay/features/main/profile/profile_screen.dart';
import 'package:cozy_stay/features/main/save/save_screen.dart';
import 'package:cozy_stay/routes/routes.dart';
import 'package:get/get.dart';
import '../features/list_hotels/list_hotel_binding.dart';
import '../features/list_hotels/list_hotel_screen.dart';
import '../features/main/main_binding.dart';
import '../features/main/main_screen.dart';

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
