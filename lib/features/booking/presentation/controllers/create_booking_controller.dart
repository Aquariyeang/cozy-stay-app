import 'package:cozy_stay/core/widgets/dialogs/error_dialog.dart';
import 'package:cozy_stay/features/booking/domain/entities/booking_data_entity.dart';
import 'package:dio/dio.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../../../core/utils/entities/booking_entity.dart';
import '../../../../core/utils/entities/response_entity.dart';
import '../../domain/use_case/booking_use_case.dart';

class CreateBookingController extends GetxController {
  final BookingUseCase _useCase;
  CreateBookingController(this._useCase);
  //------------------------------------------------------------------//
  RxBool isLoading = true.obs;
  late int bookingId;
  //------------------------------------------------------------------//
  //-----------------------Create Booking---------------------------//
  Future<void> createBooking({required FormData bookingData}) async {
    isLoading(true);
    final response = await _useCase.createBooking(bookingData: bookingData);
    bookingId = response.booking.id;
    isLoading(false);
    if (!response.success) {
      showErrorDialog(Get.context!, "Error");
    }
  }
}
