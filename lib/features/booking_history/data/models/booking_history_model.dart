import '../../domain/entities/booking_entity.dart';
import '../../domain/entities/booking_history_entity.dart';

class BookingHistoryModel extends BookingHistoryEntity {
  BookingHistoryModel({
    required super.bookings,
    required super.summary,
    required super.count,
  });

  factory BookingHistoryModel.fromJson(Map<String, dynamic> json) {
    Map<String, List<BookingItemEntity>> bookingsMap = {};

    (json['bookings'] as Map<String, dynamic>).forEach((status, list) {
      bookingsMap[status] = (list as List)
          .map(
            (e) => BookingItemEntity(
              bookingId: e['booking_id'],
              roomTypeName: e['room_type_name'],
              primaryImage: e['primary_image'],
              checkinDate: DateTime.parse(e['checkin_date']),
              ratingStars: (e['rating_stars'] as num).toDouble(),
              finalPrice: double.parse(e['final_price'].toString()),
              isRated: e['is_rated'],
              bookingCode: e['booking_code'],
            ),
          )
          .toList();
    });

    Map<String, int> summaryMap = {};
    (json['summary'] as Map<String, dynamic>).forEach((key, value) {
      summaryMap[key] = value as int;
    });
    int count = json['count'];

    return BookingHistoryModel(
      bookings: bookingsMap,
      summary: summaryMap,
      count: count,
    );
  }
}
