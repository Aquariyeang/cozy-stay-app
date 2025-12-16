import 'package:cozy_stay/features/bakong/domains/entities/bakong_data_entity.dart';
import 'package:cozy_stay/features/bakong/domains/entities/bakong_verification_data_entity.dart';

abstract class BakongRepository {
  Future<BakongDataEntity> checkout({required int bookingId});
  Future<BakongVerificationDataEntity> verifyTransaction({
    required String md5,
    required int bookingId,
  });
}
