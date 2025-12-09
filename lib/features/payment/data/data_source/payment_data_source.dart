import 'package:cozy_stay/core/utils/constants/api_routes.dart';
import 'package:cozy_stay/core/utils/entities/response_entity.dart';
import 'package:cozy_stay/core/utils/models/response_model.dart';
import 'package:cozy_stay/core/utils/network/dio.dart';
import 'package:cozy_stay/core/widgets/dialogs/error_dialog.dart';
import 'package:cozy_stay/features/payment/data/models/payment_model.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class PaymentDataSource {
  final DioClientService _dioClientService;
  PaymentDataSource(this._dioClientService);

  Future<PaymentModel> createPayment({required int bookingId}) async {
    try {
      final response = await _dioClientService.dio.post(
        ApiRoute.createPayment(bookingId),
      );
      final responseData = PaymentModel.fromJson(response.data);
      print(response.data);
      return responseData;
    } catch (e) {
      showErrorDialog(Get.context!, e.toString());
      throw Exception(e.toString());
    }
  }

  Future<ResponseModel> checkingPaymentStatus({required int bookingId}) async {
    try {
      final response = await _dioClientService.dio.get(
        ApiRoute.checkingPaymentStatus(bookingId),
      );
      print(response);
      return ResponseModel.fromJson(response.data);
    } catch (e) {
      showErrorDialog(Get.context!, e.toString());
      throw Exception(e.toString());
    }
  }
}
