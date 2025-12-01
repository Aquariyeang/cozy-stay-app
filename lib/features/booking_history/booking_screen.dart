import 'package:cozy_stay/features/booking_history/widgets/booking_tab_bar.dart';
import 'package:flutter/material.dart';

import '../../../core/utils/helpers/size_calculator.dart';
import 'nav_screens/list_completed_bookings_screen.dart';

class BookingScreen extends StatelessWidget {
  BookingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: MyBookingTabBar(),
        body: Padding(
          padding: EdgeInsets.only(top: MyCalculator.getScreenHeight(5)),
          child: TabBarView(
            children: [
              ListCompletedBookingsScreen(),
              Container(color: Colors.blue),
              Container(color: Colors.red),
            ],
          ),
        ),
      ),
    );
  }
}
