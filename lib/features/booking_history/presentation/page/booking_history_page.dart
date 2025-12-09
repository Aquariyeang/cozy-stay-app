import 'package:cozy_stay/features/booking_history/presentation/page/list_pending_bookings_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

import '../../../../core/utils/helpers/size_calculator.dart';
import 'list_canceled_bookings_screen.dart';
import 'list_completed_bookings_screen.dart';
import '../controllers/booking_history_controller.dart';
import '../widgets/booking_tab_bar.dart';

class BookingHistoryPage extends StatelessWidget {
  BookingHistoryPage({super.key});
  final bookingHistoryController = Get.find<BookingHistoryController>();

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: MyBookingTabBar(),
        body: Padding(
          padding: EdgeInsets.only(top: MyCalculator.getScreenHeight(4)),
          child: Obx(() {
            final isLoading = bookingHistoryController.isLoading.value;
            return TabBarView(
              children: [
                !isLoading
                    ? ListCompletedBookingsScreen()
                    : Center(child: CircularProgressIndicator()),
                !isLoading
                    ? ListPendingBookingsScreen()
                    : Center(child: CircularProgressIndicator()),
                !isLoading
                    ? ListCanceledBookingsScreen()
                    : Center(child: CircularProgressIndicator()),
              ],
            );
          }),
        ),
      ),
    );
  }
}
