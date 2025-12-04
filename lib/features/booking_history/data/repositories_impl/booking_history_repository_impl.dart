import 'package:cozy_stay/features/booking_history/data/data_source/booking_history_data_source.dart';
import 'package:cozy_stay/features/booking_history/domain/entities/booking_history_entity.dart';
import 'package:cozy_stay/features/booking_history/domain/repositories/booking_history_repository.dart';

class BookingHistoryRepositoryImpl implements BookingHistoryRepository {
  final BookingHistoryDataSource _bookingHistoryDataSource;
  BookingHistoryRepositoryImpl(this._bookingHistoryDataSource);
  @override
  Future<BookingHistoryEntity> getBookingHistory() async {
    final response = await _bookingHistoryDataSource.getBookingHistory();
    return response;
  }
}
