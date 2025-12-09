import 'package:cozy_stay/features/payment/domain/repositories/payment_repository.dart';

import '../../../../core/utils/entities/response_entity.dart';
import '../entities/payment_entity.dart';

class PaymentUseCase {
  final PaymentRepository _repository;
  PaymentUseCase(this._repository);

  Future<PaymentEntity> createPayment({required int bookingId}) async {
    return await _repository.createPayment(bookingId: bookingId);
  }

  Future<ResponseEntity> checkingPaymentStatus({required int bookingId}) async {
    final response = await _repository.checkingPaymentStatus(
      bookingId: bookingId,
    );
    return response;
  }
}
