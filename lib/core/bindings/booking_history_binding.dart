import 'package:cozy_stay/core/utils/network/dio.dart';
import 'package:cozy_stay/features/booking_history/data/data_source/booking_history_data_source.dart';
import 'package:cozy_stay/features/booking_history/data/repositories_impl/booking_history_repository_impl.dart';
import 'package:cozy_stay/features/booking_history/domain/use_case/booking_history_use_case.dart';
import 'package:cozy_stay/features/booking_history/presentation/controllers/booking_history_controller.dart';
import 'package:get/get.dart';

class BookingHistoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => BookingHistoryController(
        BookingHistoryUseCase(
          BookingHistoryRepositoryImpl(
            BookingHistoryDataSource(Get.find<DioClientService>()),
          ),
        ),
      ),
      fenix: true,
    );
  }
}
