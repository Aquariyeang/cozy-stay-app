import 'package:cozy_stay/features/bakong/domains/entities/bakong_verification_entity.dart';

class BakongVerificationDataEntity {
  bool success;
  String message;
  BakongVerificationEntity data;

  BakongVerificationDataEntity({
    required this.success,
    required this.message,
    required this.data,
  });
}
