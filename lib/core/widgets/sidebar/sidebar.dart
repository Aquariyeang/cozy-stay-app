import 'package:cozy_stay/features/booking_history/presentation/controllers/booking_history_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import '../../utils/constants/images.dart';
import '../../utils/extensions/size_ext.dart';
import 'menu/sidebar_menu_item.dart';

class MySideBar extends StatelessWidget {
  MySideBar({super.key});
  final bookingHistoryController = Get.find<BookingHistoryController>();

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20),
            //--------------App Logo----------------//
            Image.asset(MyImageAsset.logo, width: 80),
            //--------------Padding----------------//
            Padding(
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  //--------------Home----------------//
                  SideBarMenuItem(
                    iconSize: 20.scale(context),
                    title: "Home",
                    assetIcon: MyImageAsset.home,
                    index: 0,
                  ),
                  //--------------Booking----------------//
                  Obx(() {
                    return SideBarMenuItem(
                      iconSize: 20.scale(context),
                      badgeCount:
                          bookingHistoryController.bookingHistory.value.count,
                      index: 1,
                      title: "Booking",
                      assetIcon: MyImageAsset.booking,
                    );
                  }),
                  //--------------Save----------------//
                  SideBarMenuItem(
                    iconSize: 20.scale(context),
                    index: 2,
                    title: "Save",
                    assetIcon: MyImageAsset.save,
                  ),
                  //--------------Profile----------------//
                  SideBarMenuItem(
                    iconSize: 20.scale(context),
                    index: 3,
                    title: "Profile",
                    assetIcon: MyImageAsset.profile,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
