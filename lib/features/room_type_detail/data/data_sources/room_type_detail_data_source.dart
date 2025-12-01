import 'package:cozy_stay/core/utils/network/dio.dart';
import 'package:cozy_stay/core/widgets/dialogs/error_dialog.dart';
import 'package:cozy_stay/features/room_type_detail/data/models/room_type_detail_data_model.dart';
import 'package:cozy_stay/features/room_type_detail/data/models/room_type_detail_model.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import '../../../../core/utils/constants/api_routes.dart';

class RoomTypeDetailDataSource {
  final DioClientService _dioClientService;
  RoomTypeDetailDataSource(this._dioClientService);

  Future<RoomTypeDetailDataModel> getRoomTypeDetail({required int id}) async {
    try {
      final response = await _dioClientService.dio.get(
        ApiRoute.getRoomTypeDetail(id),
      );
      final test = RoomTypeDetailDataModel.fromJson(response.data['data']);
      print("Length image : ${test.images.general.length}");
      return RoomTypeDetailDataModel.fromJson(response.data['data']);
    } catch (e) {
      showErrorDialog(Get.context!, e.toString());
      throw Exception(e.toString());
    }
  }
}
