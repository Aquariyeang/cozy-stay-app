import 'package:cozy_stay/features/booking_detail/domain/entities/booking_detail_entity.dart';
import 'package:cozy_stay/features/booking_detail/domain/repositories/booking_detail_repository.dart';

class BookingDetailUseCase {
  final BookingDetailRepository _bookingDetailRepository;
  BookingDetailUseCase(this._bookingDetailRepository);
  Future<BookingDetailEntity> getBookingDetail({required int bookingId}) {
    return _bookingDetailRepository.getBookingDetail(bookingId: bookingId);
  }
}
