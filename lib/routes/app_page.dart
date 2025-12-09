import 'package:cozy_stay/core/bindings/booking_binding.dart';
import 'package:cozy_stay/core/bindings/payment_binding.dart';
import 'package:cozy_stay/core/bindings/register_binding.dart';
import 'package:cozy_stay/core/bindings/room_type_detail_binding.dart';
import 'package:cozy_stay/features/auth/presentation/page/login/login_page.dart';
import 'package:cozy_stay/features/home/presentation/page/home_page.dart';
import 'package:cozy_stay/features/payment/presentation/page/payment_page.dart';
import 'package:cozy_stay/features/payment/presentation/page/paypal_screen.dart';
import 'package:cozy_stay/features/room_type_detail/presentation/page/room_type_detail_page.dart';
import 'package:cozy_stay/routes/routes.dart';
import 'package:get/get.dart';
import '../core/bindings/create_booking_binding.dart';
import '../features/auth/presentation/page/register/register_page.dart';
import '../features/booking_history/presentation/page/booking_history_page.dart';
import '../features/main/main_binding.dart';
import '../features/main/main_screen.dart';
import '../features/profile/presentation/page/profile_page.dart';
import '../features/save/save_screen.dart';

class AppPage {
  static List<GetPage> pages = [
    GetPage(
      name: MyRoute.main,
      page: () => MainScreen(),
      binding: MainBinding(),
    ),
    GetPage(name: MyRoute.save, page: () => SaveScreen()),
    GetPage(name: MyRoute.login, page: () => LoginPage()),
    GetPage(
      name: MyRoute.register,
      binding: RegisterBinding(),
      page: () => RegisterPage(),
    ),
  ];
}
