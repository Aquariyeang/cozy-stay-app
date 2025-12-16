import 'dart:async';

import 'package:cozy_stay/core/utils/controllers/loading_controller.dart';
import 'package:cozy_stay/core/widgets/dialogs/success_dialog.dart';
import 'package:cozy_stay/features/bakong/domains/entities/bakong_data_entity.dart';
import 'package:cozy_stay/features/bakong/domains/entities/bakong_verification_data_entity.dart';
import 'package:cozy_stay/features/bakong/domains/use_case/bakong_use_case.dart';
import 'package:cozy_stay/features/booking_history/presentation/controllers/booking_history_controller.dart';
import 'package:get/get.dart';

class BakongController extends GetxController {
  final BakongUseCase _useCase;
  BakongController(this._useCase);

  //--------------------------------Attributes--------------------------------//
  Timer? _pollingTimer;
  bool _isVerifying = false;

  final Rxn<BakongDataEntity> bakongData = Rxn<BakongDataEntity>();
  final Rxn<BakongVerificationDataEntity> bakongVerifyData =
      Rxn<BakongVerificationDataEntity>();
  //---------------------------------//--------------------------------------//

  //--------------------------------Check Out--------------------------------//

  Future<void> checkout({required int bookingId}) async {
    Get.find<LoadingController>().showLoading();
    final response = await _useCase.checkout(bookingId: bookingId);
    Get.find<LoadingController>().hideLoading();
    bakongData.value = response;
    update();
  }
  //---------------------------------//--------------------------------------//

  //----------------------------Verify Transaction---------------------------//
  Future<void> verifyTransaction({
    required String md5,
    required int bookingId,
    int? navId,
  }) async {
    if (_isVerifying) return;
    _isVerifying = true;
    final response = await _useCase.verifyTransaction(
      md5: md5,
      bookingId: bookingId,
    );
    _isVerifying = false;
    if (!response.success) {
      return;
    }
    bakongVerifyData.value = response;
    showingPaymentSuccessDialog(response, navId);
    stopPolling();
  }

  //---------------------------------//--------------------------------------//
  //-------------------Show Success Dialog With Actions----------------------//
  void showingPaymentSuccessDialog(
    BakongVerificationDataEntity response,
    int? navId,
  ) {
    showPaymentSuccessDialog(
      Get.context!,
      response.message,
      onPressed: () {
        Get.back();
        Get.nestedKey(navId)?.currentState?.popUntil((route) => route.isFirst);
        Get.find<BookingHistoryController>().getBookingHistory();
      },
    );
  }

  //---------------------------------//--------------------------------------//
  //-----------------------Start Polling Verification------------------------//
  void startPolling({required String md5, required int bookingId, int? navId}) {
    stopPolling();
    _pollingTimer = Timer.periodic(
      Duration(seconds: 2),
      (timer) =>
          verifyTransaction(md5: md5, bookingId: bookingId, navId: navId),
    );
  }

  //---------------------------------//--------------------------------------//
  //--------------------------------Stop polling-----------------------------//
  void stopPolling() {
    _pollingTimer?.cancel();
    _pollingTimer = null;
  }

  //---------------------------------//--------------------------------------//
  @override
  void onClose() {
    stopPolling();
    super.onClose();
  }
}
