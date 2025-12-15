import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/controllers/bottom_nav_bar_controller.dart';

class MainPageWrapper extends StatelessWidget {
  final Widget child;
  bool isShowBottomNavBar;

  MainPageWrapper({
    super.key,
    required this.child,
    required this.isShowBottomNavBar,
  });

  @override
  Widget build(BuildContext context) {
    final bottomNav = Get.find<BottomNavBarController>();
    Future.microtask(() {
      bottomNav.isShow.value = isShowBottomNavBar;
    });
    final previousState = bottomNav.isShow.value;

    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          bottomNav.isShow.value = previousState;
        }
      },
      child: child,
    );
  }
}
