import 'package:cozy_stay/core/utils/network/auth_service.dart';
import 'package:cozy_stay/features/booking_history/domain/use_case/booking_history_use_case.dart';
import 'package:get/get.dart';

import '../../domain/entities/booking_history_entity.dart';

class BookingHistoryController extends GetxController {
  final BookingHistoryUseCase _bookingHistoryUseCase;
  BookingHistoryController(this._bookingHistoryUseCase);

  RxBool isLoading = true.obs;

  Rx<BookingHistoryEntity> bookingHistory = BookingHistoryEntity(
    bookings: {},
    summary: {},
    count: 0,
  ).obs;

  Future<void> getBookingHistory() async {
    print("Calling Booking History");
    try {
      isLoading(true);
      await Future.delayed(Duration(seconds: 5));
      final bookingHistory = await _bookingHistoryUseCase.getBookingHistory();
      this.bookingHistory.value = bookingHistory;
      isLoading(false);
    } catch (e, stackTrace) {
      print('Error fetching booking history: $e');
      print(stackTrace);
    }
  }

  @override
  void onReady() {
    print("Calling On Ready In Booking History");
    if (AuthService.to.isAuth) getBookingHistory();
    super.onReady();
  }
}
