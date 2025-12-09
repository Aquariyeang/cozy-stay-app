import 'package:cozy_stay/core/utils/entities/response_entity.dart';
import 'package:cozy_stay/features/booking/domain/repositories/booking_repository.dart';
import 'package:dio/dio.dart';

import '../entities/booking_data_entity.dart';

class BookingUseCase {
  final BookingRepository _repository;
  BookingUseCase(this._repository);

  Future<ResponseEntity> checkAvailability(FormData bookingData) async {
    return await _repository.checkAvailability(bookingData);
  }

  Future<BookingDataEntity> createBooking({
    required FormData bookingData,
  }) async {
    return await _repository.createBooking(bookingData);
  }
}
