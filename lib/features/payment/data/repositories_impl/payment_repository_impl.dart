import 'package:cozy_stay/core/utils/entities/response_entity.dart';
import 'package:cozy_stay/features/payment/domain/entities/payment_entity.dart';
import 'package:cozy_stay/features/payment/domain/repositories/payment_repository.dart';

import '../data_source/payment_data_source.dart';

class PaymentRepositoryImpl implements PaymentRepository {
  final PaymentDataSource _paymentDataSource;
  PaymentRepositoryImpl(this._paymentDataSource);
  @override
  Future<PaymentEntity> createPayment({required int bookingId}) async {
    return await _paymentDataSource.createPayment(bookingId: bookingId);
  }

  @override
  Future<ResponseEntity> checkingPaymentStatus({required int bookingId}) async {
    final response = await _paymentDataSource.checkingPaymentStatus(
      bookingId: bookingId,
    );
    return response;
  }
}
