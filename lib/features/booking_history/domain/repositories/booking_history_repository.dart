import 'package:cozy_stay/features/booking_history/domain/entities/booking_history_entity.dart';

abstract class BookingHistoryRepository {
  Future<BookingHistoryEntity> getBookingHistory();
}
