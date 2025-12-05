import 'package:cozy_stay/features/booking_detail/domain/entities/booking_detail_entity.dart';
import 'package:cozy_stay/features/booking_detail/domain/repositories/booking_detail_repository.dart';

import '../data_source/booking_detail_data_source.dart';

class BookingDetailRepositoriesImpl implements BookingDetailRepository {
  final BookingDetailDataSource _bookingDetailDataSource;

  BookingDetailRepositoriesImpl(this._bookingDetailDataSource);

  @override
  Future<BookingDetailEntity> getBookingDetail({required int bookingId}) async {
    final response = await _bookingDetailDataSource.getBookingDetail(
      bookingId: bookingId,
    );
    return response;
  }
}
