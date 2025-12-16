import 'package:cozy_stay/core/bindings/bakong_binding.dart';
import 'package:cozy_stay/core/bindings/home_binding.dart';
import 'package:cozy_stay/core/bindings/list_hotel_binding.dart';
import 'package:cozy_stay/core/bindings/payment_binding.dart';
import 'package:cozy_stay/core/utils/constants/navigation_id.dart';
import 'package:cozy_stay/core/widgets/wrappers/main_page_wrapper.dart';
import 'package:cozy_stay/features/bakong/presentation/page/bakong_page.dart';

import 'package:cozy_stay/features/payment/presentation/page/payment_page.dart';
import 'package:cozy_stay/features/room_type_detail/presentation/page/room_type_detail_page.dart';
import 'package:cozy_stay/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/routes/default_route.dart';
import '../core/bindings/auth_binding.dart';
import '../core/bindings/booking_binding.dart';
import '../core/bindings/create_booking_binding.dart';
import '../core/bindings/hotel_detail_binding.dart';
import '../core/bindings/room_type_detail_binding.dart';
import '../core/bindings/verify_code_binding.dart';
import '../core/utils/controllers/bottom_nav_bar_controller.dart';
import '../features/auth/presentation/page/login/login_page.dart';
import '../features/auth/presentation/page/verify_page/verify_page.dart';
import '../features/home/presentation/page/home_page.dart';
import '../features/hotel_detail/presentation/page/hotel_detail_page.dart';
import '../features/list_hotels/presentation/page/list_hotel_page.dart';

class HomeRoutes extends StatelessWidget {
  const HomeRoutes({super.key});
  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: Get.nestedKey(MyNavIDs.home),
      initialRoute: MyRoute.home,
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case MyRoute.home:
            {
              return GetPageRoute(
                binding: HomeBinding(),
                settings: settings,
                page: () => MainPageWrapper(
                  isShowBottomNavBar: true,
                  child: HomePage(),
                ),
              );
            }
          case MyRoute.listHotel:
            {
              return GetPageRoute(
                settings: settings,
                binding: ListHotelBinding(),
                page: () => MainPageWrapper(
                  isShowBottomNavBar: true,
                  child: ListHotelPage(
                    arguments: settings.arguments as Map<String, dynamic>,
                  ),
                ),
              );
            }
          case MyRoute.hotelDetail:
            {
              return GetPageRoute(
                settings: settings,
                binding: HotelDetailBinding(
                  hotelId: settings.arguments is Map
                      ? (settings.arguments as Map)['id']
                      : 0,
                ),
                page: () => MainPageWrapper(
                  isShowBottomNavBar: true,
                  child: HotelDetailPage(
                    cover: settings.arguments is Map
                        ? (settings.arguments as Map)['hotelCover']
                        : '',
                    profile: settings.arguments is Map
                        ? (settings.arguments as Map)['hotelProfile']
                        : '',
                    hotelName: settings.arguments is Map
                        ? (settings.arguments as Map)['hotelName']
                        : '',
                  ),
                ),
              );
            }
          case MyRoute.payment:
            {
              return GetPageRoute(
                settings: settings,
                binding: PaymentBinding(),
                page: () => PaymentPage(
                  navId: MyNavIDs.home,
                  bookingId: settings.arguments is Map
                      ? (settings.arguments as Map)['bookingId']
                      : 0,
                ),
              );
            }
          case MyRoute.bakong:
            {
              return GetPageRoute(
                binding: BakongBinding(),
                page: () => MainPageWrapper(
                  child: BakongPage(
                    bookingId: settings.arguments is Map
                        ? (settings.arguments as Map)['bookingId']
                        : 0,
                    navId: MyNavIDs.home,
                  ),
                  isShowBottomNavBar: false,
                ),
              );
            }
          case MyRoute.roomTypeDetail:
            {
              return GetPageRoute(
                settings: settings,
                bindings: [
                  RoomTypeDetailBinding(
                    id: settings.arguments is Map
                        ? (settings.arguments as Map)['id']
                        : '',
                  ),
                  BookingBinding(),
                  CreateBookingBinding(),
                ],
                page: () => MainPageWrapper(
                  isShowBottomNavBar: false,
                  child: RoomTypeDetailPage(
                    name: settings.arguments is Map
                        ? (settings.arguments as Map)['name']
                        : '',
                  ),
                ),
              );
            }
          case MyRoute.login:
            {
              return GetPageRoute(
                settings: settings,
                binding: AuthBinding(),
                page: () => MainPageWrapper(
                  isShowBottomNavBar: false,
                  child: LoginPage(navId: MyNavIDs.home),
                ),
              );
            }
          case MyRoute.verify:
            {
              return GetPageRoute(
                settings: settings,
                binding: VerifyCodeBinding(),
                page: () => MainPageWrapper(
                  child: VerifyPage(
                    email: settings.arguments is Map
                        ? (settings.arguments as Map)['email']
                        : '',
                    navId: MyNavIDs.home,
                  ),
                  isShowBottomNavBar: false,
                ),
              );
            }
        }
        return null;
      },
    );
  }
}
