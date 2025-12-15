import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../utils/controllers/bottom_nav_bar_controller.dart';
import '../../../utils/helpers/size_calculator.dart';
import '../../sidebar/sidebar.dart';

class TabletLayout extends StatelessWidget {
  TabletLayout({super.key, this.tablet});
  Widget? tablet;
  final sideBarController = Get.find<BottomNavBarController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Obx(() {
            return sideBarController.isShow.value
                ? SizedBox(
                    width: MyCalculator.getScreenWidth(25),
                    child: MySideBar(),
                  )
                : SizedBox.shrink();
          }),
          Expanded(child: tablet ?? SizedBox()),
        ],
      ),
    );
  }
}
