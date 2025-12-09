import 'package:cozy_stay/core/utils/entities/response_entity.dart';
import 'package:cozy_stay/features/payment/domain/use_case/payment_use_case.dart';
import 'package:get/get.dart';

class PaymentController extends GetxController {
  final PaymentUseCase _useCase;
  PaymentController(this._useCase);
  RxInt selectedIndex = 0.obs;
  void onSelectedIndex(int index) {
    selectedIndex.value = index;
  }

  Rx<ResponseEntity> paymentStatus = ResponseEntity(
    message: '',
    success: false,
  ).obs;

  Rx<String> approvalUrl = ''.obs;
  Rx<bool> isLoading = true.obs;

  Rx<bool> checkingLoading = false.obs;

  Future<void> createPayment({required int bookingId}) async {
    isLoading(true);
    final response = await _useCase.createPayment(bookingId: bookingId);
    approvalUrl.value = response.approveUrl;
    isLoading(false);
  }

  Future<void> checkingPaymentStatus({required int bookingId}) async {
    checkingLoading(true);
    await Future.delayed(Duration(seconds: 5));
    final response = await _useCase.checkingPaymentStatus(bookingId: bookingId);
    print(response);
    paymentStatus.value = response;
    checkingLoading(false);
  }
}
