import 'package:cozy_stay/features/bakong/domains/entities/bakong_verification_data_entity.dart';

import 'bakong_verification_model.dart';

class BakongVerificationDataModel extends BakongVerificationDataEntity {
  BakongVerificationDataModel({
    required super.success,
    required super.message,
    required super.data,
  });

  factory BakongVerificationDataModel.fromJson(Map<String, dynamic> json) {
    return BakongVerificationDataModel(
      success: json['success'],
      message: json['message'],
      data: BakongVerificationModel.fromJson(json['data']),
    );
  }
}
