import 'package:cozy_stay/features/bakong/domains/entities/bakong_data_entity.dart';
import 'package:cozy_stay/features/bakong/domains/entities/bakong_verification_data_entity.dart';
import 'package:cozy_stay/features/bakong/domains/repositories/bakong_repository.dart';

import '../data_source/bakong_data_source.dart';

class BakongRepositoryImpl extends BakongRepository {
  final BakongDataSource _bakongDataSource;
  BakongRepositoryImpl(this._bakongDataSource);

  @override
  Future<BakongDataEntity> checkout({required int bookingId}) async {
    final response = await _bakongDataSource.checkout(bookingId: bookingId);
    return response;
  }

  @override
  Future<BakongVerificationDataEntity> verifyTransaction({
    required String md5,
    required int bookingId,
  }) async {
    final response = await _bakongDataSource.verifyTransaction(
      md5: md5,
      bookingId: bookingId,
    );
    return response;
  }
}
