import 'package:cozy_stay/core/utils/entities/booking_entity.dart';

class BookingDataEntity {
  final BookingEntity booking;
  final bool success;
  BookingDataEntity({required this.booking, required this.success});
}
