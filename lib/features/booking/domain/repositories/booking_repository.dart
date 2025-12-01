import 'package:dio/dio.dart';

abstract class BookingRepository {
  Future<void> createBooking(int roomId, FormData bookingData);
}
