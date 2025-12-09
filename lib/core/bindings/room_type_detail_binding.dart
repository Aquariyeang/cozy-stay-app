import 'package:cozy_stay/features/booking/data/repositories_impl/booking_repository_impl.dart';
import 'package:cozy_stay/features/booking/domain/use_case/booking_use_case.dart';
import 'package:cozy_stay/features/booking/presentation/controllers/booking_controller.dart';
import 'package:cozy_stay/features/room_type_detail/presentation/controllers/room_type_detail_controller.dart';
import 'package:get/get.dart';
import '../../features/booking/data/data_source/booking_data_source.dart';
import '../../features/room_type_detail/data/data_sources/room_type_detail_data_source.dart';
import '../../features/room_type_detail/data/repositories_impl/room_type_detail_repositories_impl.dart';
import '../../features/room_type_detail/domain/use_case/room_type_detail_use_case.dart';
import '../utils/network/dio.dart';

class RoomTypeDetailBinding extends Bindings {
  int id;
  @override
  RoomTypeDetailBinding({required this.id});
  void dependencies() {
    Get.lazyPut(
      () => RoomTypeDetailController(
        id: id,
        RoomTypeDetailUseCase(
          RoomTypeDetailRepositoryImpl(
            RoomTypeDetailDataSource(Get.find<DioClientService>()),
          ),
        ),
      ),
      fenix: true,
    );
  }
}
