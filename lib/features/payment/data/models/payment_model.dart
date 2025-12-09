import 'package:cozy_stay/features/payment/domain/entities/payment_entity.dart';

class PaymentModel extends PaymentEntity {
  PaymentModel({required super.approveUrl, required super.success});

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      approveUrl: json['link'] ?? '',
      success: json['success'],
    );
  }
}
