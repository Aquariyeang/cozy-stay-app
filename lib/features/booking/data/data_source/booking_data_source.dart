import 'package:cozy_stay/core/utils/constants/api_routes.dart';
import 'package:cozy_stay/core/utils/models/response_model.dart';
import 'package:cozy_stay/core/utils/network/dio.dart';
import 'package:cozy_stay/core/widgets/dialogs/error_dialog.dart';
import 'package:cozy_stay/features/booking/data/models/booking_data_model.dart';
import 'package:dio/dio.dart';

import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class BookingDataSource {
  final DioClientService _dioClientService;
  BookingDataSource(this._dioClientService);
  Future<ResponseModel> checkAvailability(FormData bookingData) async {
    try {
      final response = await _dioClientService.dio.post(
        ApiRoute.checkAvailability,
        data: bookingData,
      );
      print(response.data['errors']);
      return ResponseModel.fromJson(response.data);
    } catch (e) {
      showErrorDialog(Get.context!, e.toString());
      throw Exception(e);
    }
  }

  Future<BookingDataModel> createBooking(FormData bookingData) async {
    try {
      final response = await _dioClientService.dio.post(
        ApiRoute.createBooking,
        data: bookingData,
      );
      print(response.data['data']);
      return BookingDataModel.fromJson(response.data['data']);
    } catch (e) {
      showErrorDialog(Get.context!, e.toString());
      throw Exception(e);
    }
  }
}
