import 'package:animated_segmented_tab_control/animated_segmented_tab_control.dart';
import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/network/auth_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/constants/images.dart';
import '../../../../core/utils/extensions/color_theme_ext.dart';
import '../../../../core/utils/extensions/size_ext.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';
import '../../../../core/utils/helpers/size_calculator.dart';
import '../controllers/booking_history_controller.dart';

class MyBookingTabBar extends StatelessWidget implements PreferredSizeWidget {
  MyBookingTabBar({super.key});
  final bookingHistoryController = Get.find<BookingHistoryController>();
  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Image.asset(
          MyImageAsset.angkor,
          fit: BoxFit.cover,
          width: double.infinity,
        ),
        Positioned(
          right: 10,
          left: 10,
          bottom: -20,
          child: Obx(() {
            final summary =
                bookingHistoryController.bookingHistory.value.summary;
            return SegmentedTabControl(
              tabPadding: EdgeInsets.all(5),
              height: 50.scale(context),
              barDecoration: BoxDecoration(
                color: context.card,
                borderRadius: BorderRadius.circular(12),
              ),

              tabTextColor: MyColor.mazarineBlue,
              textStyle: context.txt.bodyLarge,
              indicatorPadding: PaddingCustom.xsPadding,
              tabs: [
                SegmentTab(
                  textColor: context.adaptive(
                    light: MyColor.mazarineBlue,
                    dark: MyColor.lynxWhite,
                  ),
                  label:
                      "Completed ${AuthService.to.isAuth ? summary["completed"] ?? "" : ''}",
                  color: MyColor.green,
                ),
                SegmentTab(
                  textColor: context.adaptive(
                    light: MyColor.mazarineBlue,
                    dark: MyColor.lynxWhite,
                  ),
                  label:
                      "Pending ${AuthService.to.isAuth ? summary["pending"] ?? "" : ''}",
                  color: MyColor.orange,
                ),
                SegmentTab(
                  textColor: context.adaptive(
                    light: MyColor.mazarineBlue,
                    dark: MyColor.lynxWhite,
                  ),
                  label:
                      "Canceled ${AuthService.to.isAuth ? summary["canceled"] ?? "" : ''}",
                  color: MyColor.red,
                ),
              ],
            );
          }),
        ),
      ],
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(MyCalculator.getScreenHeight(10));
}
