import 'package:cozy_stay/core/utils/entities/response_entity.dart';
import 'package:dio/dio.dart';

abstract class BookingRepository {
  Future<ResponseEntity> checkAvailability(FormData bookingData);
  Future<void> createBooking(int roomId, FormData bookingData);
}
