import 'package:cozy_stay/features/bakong/domains/entities/response_data_entity.dart';

class BakongVerificationEntity {
  int responseCode;
  String responseMessage;
  ResponseDataEntity? data;
  BakongVerificationEntity({
    required this.responseCode,
    required this.responseMessage,
    this.data,
  });
}
