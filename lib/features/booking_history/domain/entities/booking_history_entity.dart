import 'booking_entity.dart';

class BookingHistoryEntity {
  final Map<String, List<BookingItemEntity>> bookings;
  final Map<String, int> summary;
  final int count;

  BookingHistoryEntity({
    required this.bookings,
    required this.summary,
    required this.count,
  });
}
