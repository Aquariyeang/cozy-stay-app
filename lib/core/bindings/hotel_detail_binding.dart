import 'package:cozy_stay/core/utils/network/dio.dart';
import 'package:cozy_stay/features/hotel_detail/data/data_source/hotel_detail_data_source.dart';
import 'package:cozy_stay/features/hotel_detail/data/repositories_impl/room_type_repositories_impl.dart';
import 'package:cozy_stay/features/hotel_detail/presentation/controller/hotel_detail_controller.dart';
import 'package:cozy_stay/features/hotel_detail/presentation/controller/room_type_controller.dart';
import 'package:get/get.dart';

import '../../features/hotel_detail/domain/use_case/hotel_detail_use_case.dart';

class HotelDetailBinding extends Bindings {
  final hotelId;
  HotelDetailBinding({required this.hotelId});
  @override
  void dependencies() {
    final useCase = Get.put(
      HotelDetailUseCase(
        RoomTypeRepositoriesImpl(
          HotelDetailDataSource(Get.find<DioClientService>()),
        ),
      ),
    );
    Get.lazyPut(() => HotelDetailController());
    Get.lazyPut(() => RoomTypeController(useCase: useCase, hotelId: hotelId));
  }
}
