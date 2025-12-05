import 'package:cozy_stay/core/utils/network/dio.dart';
import 'package:cozy_stay/features/booking_detail/data/data_source/booking_detail_data_source.dart';
import 'package:cozy_stay/features/booking_detail/data/repositories_impl/booking_detail_repositories_impl.dart';
import 'package:cozy_stay/features/booking_detail/domain/use_case/booking_detail_use_case.dart';
import 'package:cozy_stay/features/booking_detail/presentation/controllers/booking_detail_controller.dart';
import 'package:get/get.dart';

class BookingDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => BookingDetailController(
        bookingDetailUseCase: BookingDetailUseCase(
          BookingDetailRepositoriesImpl(
            BookingDetailDataSource(Get.find<DioClientService>()),
          ),
        ),
      ),
      fenix: true,
    );
  }
}
