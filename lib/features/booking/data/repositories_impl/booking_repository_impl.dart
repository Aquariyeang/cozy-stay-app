import 'package:cozy_stay/core/utils/entities/response_entity.dart';
import 'package:cozy_stay/features/booking/data/data_source/booking_data_source.dart';
import 'package:dio/dio.dart';

import '../../domain/repositories/booking_repository.dart';

class BookingRepositoryImpl implements BookingRepository {
  final BookingDataSource _bookingDataSource;
  BookingRepositoryImpl(this._bookingDataSource);
  @override
  Future<ResponseEntity> checkAvailability(FormData bookingData) async {
    return await _bookingDataSource.checkAvailability(bookingData);
  }

  @override
  Future<ResponseEntity> createBooking(FormData bookingData) async {
    final response = await _bookingDataSource.createBooking(bookingData);
    return response;
  }
}
