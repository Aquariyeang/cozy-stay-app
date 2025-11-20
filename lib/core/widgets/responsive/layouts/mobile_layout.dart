import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../bottom_nav_bar/bottom_nav_bar.dart';

class MobileLayout extends StatelessWidget {
  MobileLayout({super.key, this.mobile});
  Widget? mobile;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: mobile,
      bottomNavigationBar: MyMainBottomNavBar(),
    );
  }
}
