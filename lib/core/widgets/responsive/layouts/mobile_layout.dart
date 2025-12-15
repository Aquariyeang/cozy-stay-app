import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/controllers/bottom_nav_bar_controller.dart';
import '../../bottom_nav_bar/bottom_nav_bar.dart';

class MobileLayout extends StatelessWidget {
  MobileLayout({super.key, this.mobile});
  final bottomNavBarController = Get.find<BottomNavBarController>();
  final Widget? mobile;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Stack(
        children: [
          // Main content
          mobile ?? SizedBox.shrink(),

          // Bottom nav bar
          Align(
            alignment: Alignment.bottomCenter,
            child: Obx(() {
              return AnimatedSlide(
                offset: bottomNavBarController.isShow.value
                    ? Offset(0, 0) // visible
                    : Offset(0, 1), // hidden below
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                child: MyMainBottomNavBar(),
              );
            }),
          ),
        ],
      ),
    );
  }
}
