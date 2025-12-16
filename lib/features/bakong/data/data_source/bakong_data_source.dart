import 'package:cozy_stay/core/utils/constants/api_routes.dart';
import 'package:cozy_stay/core/utils/network/dio.dart';
import 'package:cozy_stay/core/widgets/dialogs/error_dialog.dart';
import 'package:cozy_stay/features/bakong/data/models/bakong_data_model.dart';
import 'package:cozy_stay/features/bakong/data/models/bakong_verification_data_model.dart';
import 'package:get/get.dart';

class BakongDataSource {
  final DioClientService _dioClientService;
  BakongDataSource(this._dioClientService);

  Future<BakongDataModel> checkout({required int bookingId}) async {
    try {
      final response = await _dioClientService.dio.post(
        ApiRoute.checkout(bookingId),
      );
      return BakongDataModel.fromJson(response.data);
    } catch (e) {
      showErrorDialog(Get.context!, e.toString());
      throw Exception(e);
    }
  }

  Future<BakongVerificationDataModel> verifyTransaction({
    required String md5,
    required int bookingId,
  }) async {
    try {
      final response = await _dioClientService.dio.post(
        ApiRoute.verifyTransaction(bookingId),
        data: {"md5": md5},
      );
      return BakongVerificationDataModel.fromJson(response.data);
    } catch (e) {
      showErrorDialog(Get.context!, e.toString());
      throw Exception(e);
    }
  }
}
