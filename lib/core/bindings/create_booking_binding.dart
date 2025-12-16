import 'package:cozy_stay/features/booking/presentation/controllers/create_booking_controller.dart';
import 'package:get/get.dart';

import '../../features/booking/data/data_source/booking_data_source.dart';
import '../../features/booking/data/repositories_impl/booking_repository_impl.dart';
import '../../features/booking/domain/use_case/booking_use_case.dart';
import '../utils/network/dio.dart';

class CreateBookingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => CreateBookingController(
        BookingUseCase(
          BookingRepositoryImpl(
            BookingDataSource(Get.find<DioClientService>()),
          ),
        ),
      ),
      fenix: true,
    );
  }
}
