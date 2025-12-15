import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/extensions/color_theme_ext.dart';
import 'package:cozy_stay/core/utils/network/auth_service.dart';
import 'package:cozy_stay/features/booking_history/presentation/controllers/booking_history_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import '../../../features/main/main_controller.dart';
import '../../utils/constants/colors.dart';
import '../../utils/constants/images.dart';
import '../../utils/extensions/text_theme_ext.dart';
import '../icons/svg_icon.dart';
import 'widgets/bottom_nav_bar.dart';

class MyMainBottomNavBar extends StatelessWidget {
  MyMainBottomNavBar({super.key});
  final mainController = Get.find<MainController>();
  final bookingHistoryController = Get.find<BookingHistoryController>();
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      print("Build");
      final count = bookingHistoryController.bookingHistory.value.count;
      return NavigationView(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        color: MyColor.primary,
        onChangePage: (e) {
          mainController.onTap(e);
        },
        items: [
          ItemNavigationView(
            childBefore: MySvgIcon(
              assetIcon: MyImageAsset.home,
              size: IconSize.normal,
              color: context.adaptive(
                light: MyColor.blueBerrySoda,
                dark: MyColor.blueBerrySoda,
              ),
            ),
            childAfter: MySvgIcon(
              assetIcon: MyImageAsset.homeBold,
              size: IconSize.normal,
            ),
            title: 'Home',
          ),
          ItemNavigationView(
            badgeCount: AuthService.to.isLoggedIn.value ? count : null,
            title: 'Booking',
            childBefore: MySvgIcon(
              assetIcon: MyImageAsset.booking,
              size: IconSize.normal,
              color: MyColor.blueBerrySoda,
            ),
            childAfter: MySvgIcon(
              assetIcon: MyImageAsset.bookingBold,
              size: IconSize.normal,
            ),
          ),
          ItemNavigationView(
            title: 'Favorite',
            childBefore: MySvgIcon(
              assetIcon: MyImageAsset.save,
              size: IconSize.normal,
              color: MyColor.blueBerrySoda,
            ),
            childAfter: MySvgIcon(
              assetIcon: MyImageAsset.saveBold,
              size: IconSize.normal,
            ),
          ),
          ItemNavigationView(
            title: 'Profile',
            childBefore: MySvgIcon(
              assetIcon: MyImageAsset.profile,
              size: IconSize.normal,
              color: MyColor.blueBerrySoda,
            ),
            childAfter: MySvgIcon(
              assetIcon: MyImageAsset.profileBold,
              size: IconSize.normal,
            ),
          ),
        ],
      );
    });
  }
}
