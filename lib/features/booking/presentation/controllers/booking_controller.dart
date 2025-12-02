import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:cozy_stay/core/utils/entities/response_entity.dart';

import 'package:flutter/cupertino.dart';
import 'package:dio/dio.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../../../core/utils/constants/date_picker_config.dart';
import '../../../../core/utils/helpers/validators.dart';
import '../../domain/use_case/booking_use_case.dart';

class BookingController extends GetxController {
  final BookingUseCase _useCase;
  BookingController(this._useCase);
  //-----------------------------------------------------------------------------------//
  RxBool isLoading = false.obs;
  Rx<ResponseEntity> availabilityResponse = ResponseEntity(
    message: "",
    success: false,
  ).obs;

  //-----------------------------------------------------------------------------------//
  var dateValue = <DateTime?>[].obs;
  var checkInTxtController = TextEditingController();
  var checkOutTxtController = TextEditingController();

  DateTime get today => DateTime.now();
  DateTime get tomorrow => DateTime.now().add(Duration(days: 1));

  DateTime get checkIn => dateValue.isNotEmpty ? dateValue[0]! : today;
  DateTime get checkOut => dateValue.length == 2 ? dateValue[1]! : tomorrow;
  int get nights => (checkOut.difference(checkIn).inDays);
  //----------------------------------------------------------------------------------//
  //----------------------Check Availability-----------------------//
  Future<void> checkAvailability(FormData bookingData) async {
    isLoading(true);
    await Future.delayed(Duration(seconds: 3));
    final response = await _useCase.checkAvailability(bookingData);
    availabilityResponse.value = response;
    isLoading(false);
  }

  //-----------------------Show Calendar-----------------------//
  Future<void> showCalendar() async {
    final pickedValue = await showCalendarDatePicker2Dialog(
      context: Get.context!,
      config: config,
      dialogSize: Size(400, 400),
      value: dateValue.toList(),
    );
    if (pickedValue != null && pickedValue.isNotEmpty) {
      if (Validator.isValidatedPickedRangeDate(pickedValue)) {
        dateValue.value = pickedValue;
        availabilityResponse.value = ResponseEntity(
          message: "",
          success: false,
        );
      }
    }
  }

  @override
  void onInit() {
    dateValue.value = [today, tomorrow];
    super.onInit();
  }
}
