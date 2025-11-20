import 'package:flutter/material.dart';

import '../../../utils/helpers/size_calculator.dart';
import '../../sidebar/sidebar.dart';

class TabletLayout extends StatelessWidget {
  TabletLayout({super.key, this.tablet});
  Widget? tablet;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          SizedBox(width: MyCalculator.getScreenWidth(25), child: MySideBar()),
          Expanded(child: tablet ?? SizedBox()),
        ],
      ),
    );
  }
}
