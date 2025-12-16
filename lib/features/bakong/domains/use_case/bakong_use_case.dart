import 'package:cozy_stay/features/bakong/data/models/bakong_data_model.dart';
import 'package:cozy_stay/features/bakong/domains/entities/bakong_data_entity.dart';
import 'package:cozy_stay/features/bakong/domains/repositories/bakong_repository.dart';

import '../entities/bakong_verification_data_entity.dart';

class BakongUseCase {
  final BakongRepository _repository;
  BakongUseCase(this._repository);

  Future<BakongDataEntity> checkout({required int bookingId}) async {
    return await _repository.checkout(bookingId: bookingId);
  }

  Future<BakongVerificationDataEntity> verifyTransaction({
    required String md5,
    required int bookingId,
  }) async {
    return await _repository.verifyTransaction(md5: md5, bookingId: bookingId);
  }
}
