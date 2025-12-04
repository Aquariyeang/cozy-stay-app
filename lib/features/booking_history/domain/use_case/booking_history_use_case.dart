import '../entities/booking_history_entity.dart';
import '../repositories/booking_history_repository.dart';

class BookingHistoryUseCase {
  final BookingHistoryRepository _bookingHistoryRepository;
  BookingHistoryUseCase(this._bookingHistoryRepository);

  Future<BookingHistoryEntity> getBookingHistory() async {
    final response = await _bookingHistoryRepository.getBookingHistory();
    return response;
  }
}
