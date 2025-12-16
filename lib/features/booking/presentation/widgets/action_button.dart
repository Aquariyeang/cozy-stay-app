import 'package:cozy_stay/core/utils/constants/navigation_id.dart';
import 'package:cozy_stay/core/utils/controllers/bottom_nav_bar_controller.dart';
import 'package:cozy_stay/core/utils/controllers/loading_controller.dart';
import 'package:cozy_stay/core/utils/network/auth_service.dart';
import 'package:cozy_stay/features/booking_history/presentation/controllers/booking_history_controller.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:lottie/lottie.dart';

import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/constants/lottie.dart';
import '../../../../core/utils/helpers/formatter.dart';
import '../../../../core/widgets/button/full_round_outline_button.dart';
import '../../../../core/widgets/dialogs/dialog_helper.dart';
import '../../../../routes/routes.dart';
import '../controllers/booking_controller.dart';
import '../controllers/create_booking_controller.dart';

class ActionButton extends StatelessWidget {
  final BookingController bookingController = Get.find<BookingController>();
  final CreateBookingController createBookingController =
      Get.find<CreateBookingController>();
  final roomTypeId;
  final hotelId;
  ActionButton({required this.roomTypeId, required this.hotelId});
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final response = bookingController.availabilityResponse.value;
      if (response.success) {
        return FullRoundOutlineButton(
          color: MyColor.primary,
          buttonTitle: "Checkout Now",
          onPressed: () {
            if (AuthService.to.isAuth) {
              final bookingData = FormData.fromMap({
                "hotel_id": hotelId,
                "room_type_id": roomTypeId,
                "checkin_date": Formatter.toApiDate(
                  bookingController.checkInTxtController.text,
                ).toString(),
                "checkout_date": Formatter.toApiDate(
                  bookingController.checkOutTxtController.text,
                ).toString(),
              });
              DialogHelper.showConfirmationDialog(
                context: context,
                title: "Create Booking",
                subTitle:
                    "Please review your booking details before confirming.",
                onConfirm: () async {
                  // Close BottomSheeet
                  await onBooking(context, bookingData);
                },
              );
            } else {
              Get.toNamed(MyRoute.login, id: MyNavIDs.home);
              Get.back();
            }
          },
        );
      }

      // Check availability button
      return bookingController.isLoading.value
          ? Lottie.asset(LottieAsset.loading, height: 70, width: 70)
          : FullRoundOutlineButton(
              onPressed: () {
                onCheckAvailability();
              },
              color: MyColor.primary,
              buttonTitle: "Check Availability",
            );
    });
  }

  void onCheckAvailability() {
    final bookingData = FormData.fromMap({
      "hotel_id": hotelId,
      "room_type_id": roomTypeId,
      "checkin_date": Formatter.toApiDate(
        bookingController.checkInTxtController.text,
      ).toString(),
      "checkout_date": Formatter.toApiDate(
        bookingController.checkOutTxtController.text,
      ).toString(),
    });
    bookingController.checkAvailability(bookingData);
  }

  Future<void> onBooking(BuildContext context, FormData bookingData) async {
    // Close BottomSheeet
    Get.back();
    DialogHelper.hideLoading();
    //Show Confirm Dialog
    Get.find<LoadingController>().showLoading();
    await Future.delayed(Duration(seconds: 4));
    Get.find<LoadingController>().hideLoading();
    //Create Booking Controller
    await createBookingController.createBooking(bookingData: bookingData);
    // Go to Payment Page
    Get.toNamed(
      MyRoute.payment,
      id: MyNavIDs.home,
      arguments: {"bookingId": createBookingController.bookingId},
    );
    Get.find<BookingHistoryController>().getBookingHistory();
  }
}
