import 'package:cozy_stay/features/booking_detail/domain/entities/booking_detail_entity.dart';
import 'package:cozy_stay/features/booking_detail/domain/use_case/booking_detail_use_case.dart';
import 'package:get/get.dart';

class BookingDetailController extends GetxController {
  final BookingDetailUseCase bookingDetailUseCase;
  BookingDetailController({required this.bookingDetailUseCase});

  RxBool isLoading = false.obs;
  late BookingDetailEntity bookingDetail;

  Future<void> getBookingDetail({required int bookingId}) async {
    isLoading(true);
    final response = await bookingDetailUseCase.getBookingDetail(
      bookingId: bookingId,
    );
    bookingDetail = response;
    isLoading(false);
  }
}
