import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/constants/colors.dart';
import 'package:cozy_stay/core/utils/constants/lottie.dart';
import 'package:cozy_stay/core/utils/extensions/text_theme_ext.dart';
import 'package:cozy_stay/core/widgets/button/primary_button.dart';
import 'package:cozy_stay/core/widgets/containers/rounded_container.dart';
import 'package:cozy_stay/core/widgets/placeholders/empty_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:lottie/lottie.dart';
import '../../../../core/utils/helpers/size_calculator.dart';
import '../../../../core/utils/network/auth_service.dart';
import '../../../../routes/routes.dart';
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
    return Obx(() {
      final isLoading = bookingHistoryController.isLoading.value;
      return DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: MyBookingTabBar(),
          body: AuthService.to.isAuth
              ? Padding(
                  padding: EdgeInsets.only(
                    top: MyCalculator.getScreenHeight(4),
                  ),
                  child: TabBarView(
                    children: [
                      isLoading
                          ? Center(child: CircularProgressIndicator())
                          : ListCompletedBookingsScreen(),

                      isLoading
                          ? Center(child: CircularProgressIndicator())
                          : ListPendingBookingsScreen(),

                      isLoading
                          ? Center(child: CircularProgressIndicator())
                          : ListCanceledBookingsScreen(),
                    ],
                  ),
                )
              : EmptyWidget(),
        ),
      );
    });
  }
}
