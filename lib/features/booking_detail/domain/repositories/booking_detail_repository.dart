import 'package:cozy_stay/features/booking_detail/domain/entities/booking_detail_entity.dart';

abstract class BookingDetailRepository {
  Future<BookingDetailEntity> getBookingDetail({required int bookingId});
}
