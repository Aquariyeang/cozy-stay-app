import 'package:flutter/material.dart';

import '../../utils/constants/colors.dart';
import '../../utils/constants/shadow.dart';
import '../../utils/helpers/size_calculator.dart';
import '../appbars/background_color_appbar.dart';
import '../containers/rounded_container.dart';

class MySecondaryLayout extends StatelessWidget {
  MySecondaryLayout({super.key, required this.child});
  Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          //--------------BackgroundColor AppBar----------------//
          MyBackgroundColorAppbar(),
          //--------------Container in the middle----------------//
          Positioned(
            right: MyCalculator.getScreenWidth(3),
            left: MyCalculator.getScreenWidth(3),
            top: MyCalculator.getScreenHeight(13),
            child: MyRoundedContainer(
              color: MyColor.white,
              boxShadow: MyShadow.shadow1,
              child: child,
            ),
          ),
        ],
      ),
    );
  }
}
