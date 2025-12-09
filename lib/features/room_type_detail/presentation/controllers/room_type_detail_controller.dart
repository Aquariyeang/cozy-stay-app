import 'package:cozy_stay/core/widgets/appbars/tool_bar_content_widget.dart';
import 'package:cozy_stay/features/room_type_detail/domain/entities/room_type_detail_data_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../domain/use_case/room_type_detail_use_case.dart';

class RoomTypeDetailController extends GetxController {
  final RoomTypeDetailUseCase _useCase;
  int id;
  RoomTypeDetailController(this._useCase, {required this.id});
  //-----------------------------------------//
  late ScrollController scrollController;
  late ToolBarContentController toolbar;
  //-----------------------------------------//
  RxBool isLoading = true.obs;
  Rx<RoomTypeDetailDataEntity> roomTypeDetail =
      RoomTypeDetailDataEntity.empty().obs;
  //----------------------------------------------------------//
  Future<void> getRoomTypeDetail({required int id}) async {
    isLoading(true);

    final response = await _useCase.getRoomTypeDetail(id: id);
    roomTypeDetail.value = response;
    isLoading(false);
  }

  void addScrollListener() {
    toolbar = ToolBarContentController();
    scrollController = ScrollController();
    scrollController.addListener(() {
      if (scrollController.position.pixels > 100) {
        toolbar.isShowToolBarContent(true);
      } else {
        toolbar.isShowToolBarContent(false);
      }
    });
  }

  @override
  void onInit() {
    addScrollListener();
    super.onInit();
  }

  @override
  void onReady() {
    getRoomTypeDetail(id: id);
    super.onReady();
  }
}
