import 'package:cozy_stay/features/list_hotels/data/data_source/list_hotels_data_source.dart';
import 'package:cozy_stay/features/list_hotels/data/repositories_impl/list_hotel_repository_impl.dart';
import 'package:cozy_stay/features/list_hotels/domain/use_case/list_hotel_use_case.dart';
import 'package:cozy_stay/features/list_hotels/presentation/controllers/list_hotel_controller.dart';
import 'package:get/get.dart';

import '../utils/network/dio.dart';

class ListHotelBinding extends Bindings {
  @override
  void dependencies() {
    final dioService = Get.find<DioClientService>();
    Get.lazyPut(
      () => ListHotelController(
        useCase: ListHotelUseCase(
          repository: ListHotelRepositoryImpl(
            listHotelsDataSource: ListHotelsDataSource(dioService),
          ),
        ),
      ),
      fenix: true,
    );
  }
}
