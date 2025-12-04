import 'booking_entity.dart';

class BookingHistoryEntity {
  final Map<String, List<BookingItemEntity>> bookings;
  final Map<String, int> summary;

  BookingHistoryEntity({required this.bookings, required this.summary});
}
