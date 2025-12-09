import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import '../../../../core/utils/helpers/size_calculator.dart';
import '../../../../core/utils/network/auth_service.dart';
import '../controllers/booking_history_controller.dart';
import '../widgets/booking_tab_bar.dart';
import 'list_canceled_bookings_screen.dart';
import 'list_completed_bookings_screen.dart';
import 'list_pending_bookings_screen.dart';

class BookingHistoryPage extends StatelessWidget {
  BookingHistoryPage({super.key});

  final bookingHistoryController = Get.find<BookingHistoryController>();

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: MyBookingTabBar(),
        body: Obx(() {
          if (!AuthService.to.isLoggedIn.value) {
            return Center(child: Text("Log In Sen bro"));
          }

          final isLoading = bookingHistoryController.isLoading.value;

          return Padding(
            padding: EdgeInsets.only(top: MyCalculator.getScreenHeight(4)),
            child: TabBarView(
              children: [
                isLoading &&
                        bookingHistoryController.bookingHistory.value.isNull
                    ? Center(child: CircularProgressIndicator())
                    : ListCompletedBookingsScreen(),

                isLoading &&
                        bookingHistoryController.bookingHistory.value.isNull
                    ? Center(child: CircularProgressIndicator())
                    : ListPendingBookingsScreen(),

                isLoading &&
                        bookingHistoryController.bookingHistory.value.isNull
                    ? Center(child: CircularProgressIndicator())
                    : ListCanceledBookingsScreen(),
              ],
            ),
          );
        }),
      ),
    );
  }
}
