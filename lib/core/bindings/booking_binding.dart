import 'package:cozy_stay/features/booking/presentation/controllers/create_booking_controller.dart';
import 'package:get/get.dart';

import '../../features/booking/data/data_source/booking_data_source.dart';
import '../../features/booking/data/repositories_impl/booking_repository_impl.dart';
import '../../features/booking/domain/use_case/booking_use_case.dart';
import '../../features/booking/presentation/controllers/booking_controller.dart';
import '../utils/network/dio.dart';

class BookingBinding extends Bindings {
  @override
  void dependencies() {
    final useCase = BookingUseCase(
      BookingRepositoryImpl(BookingDataSource(Get.find<DioClientService>())),
    );
    Get.lazyPut(() => BookingController(useCase), fenix: true);
    Get.lazyPut(() => CreateBookingController(useCase), fenix: true);
  }
}
