import 'package:cozy_stay/features/bakong/domains/entities/response_data_entity.dart';

class ResponseDataModel extends ResponseDataEntity {
  ResponseDataModel({
    required super.amount,
    required super.currency,
    required super.description,
    required super.hash,
  });
  factory ResponseDataModel.fromJson(Map<String, dynamic> json) {
    return ResponseDataModel(
      amount: (json['amount'] as num?)?.toDouble(),
      currency: json['currency'],
      description: json['description'],
      hash: json['hash'],
    );
  }
}
