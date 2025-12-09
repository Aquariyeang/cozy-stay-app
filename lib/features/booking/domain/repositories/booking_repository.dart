import 'package:cozy_stay/core/utils/entities/response_entity.dart';
import 'package:cozy_stay/features/booking/domain/entities/booking_data_entity.dart';
import 'package:dio/dio.dart';

abstract class BookingRepository {
  Future<ResponseEntity> checkAvailability(FormData bookingData);
  Future<BookingDataEntity> createBooking(FormData bookingData);
}
