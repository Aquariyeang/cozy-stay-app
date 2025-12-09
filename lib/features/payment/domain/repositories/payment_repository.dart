import 'package:cozy_stay/core/utils/entities/response_entity.dart';

import '../entities/payment_entity.dart';

abstract class PaymentRepository {
  Future<PaymentEntity> createPayment({required int bookingId});
  Future<ResponseEntity> checkingPaymentStatus({required int bookingId});
}
