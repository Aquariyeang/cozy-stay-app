import 'package:cozy_stay/features/bakong/data/models/response_data_model.dart';
import 'package:cozy_stay/features/bakong/domains/entities/bakong_verification_entity.dart';

class BakongVerificationModel extends BakongVerificationEntity {
  BakongVerificationModel({
    required super.responseCode,
    required super.responseMessage,
    required super.data,
  });
  factory BakongVerificationModel.fromJson(Map<String, dynamic> json) {
    return BakongVerificationModel(
      responseCode: json['responseCode'],
      responseMessage: json['responseMessage'],
      data: json['data'] != null
          ? ResponseDataModel.fromJson(json['data'])
          : null,
    );
  }
}
