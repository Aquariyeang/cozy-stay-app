import 'package:get/get.dart';
import '../../core/utils/network/dio.dart';
import '../booking_history/data/data_source/booking_history_data_source.dart';
import '../booking_history/data/repositories_impl/booking_history_repository_impl.dart';
import '../booking_history/domain/use_case/booking_history_use_case.dart';
import '../booking_history/presentation/controllers/booking_history_controller.dart';
import 'main_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(MainController());
    Get.put(
      BookingHistoryController(
        BookingHistoryUseCase(
          BookingHistoryRepositoryImpl(
            BookingHistoryDataSource(Get.find<DioClientService>()),
          ),
        ),
      ),
    );
  }
}
