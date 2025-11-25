import 'package:cozy_stay/features/home/presentation/page/home_page.dart';
import 'package:cozy_stay/features/hotel_detail/presentation/screen/hotel_detail_screen.dart';
import 'package:cozy_stay/routes/routes.dart';
import 'package:get/get.dart';
import '../features/booking/booking_screen.dart';
import '../features/list_hotels/presentation/page/list_hotel_page.dart';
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
    GetPage(name: MyRoute.home, page: () => HomePage()),
    GetPage(name: MyRoute.booking, page: () => BookingScreen()),
    GetPage(name: MyRoute.save, page: () => SaveScreen()),
    GetPage(name: MyRoute.profile, page: () => ProfileScreen()),
    GetPage(name: MyRoute.hotelDetail, page: () => HotelDetailPage()),
  ];
}
