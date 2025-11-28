import 'package:cozy_stay/features/hotel_detail/domain/entities/room_type_entity.dart';
import 'package:cozy_stay/features/hotel_detail/domain/use_case/hotel_detail_use_case.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../core/utils/network/dio.dart';

class RoomTypeController extends GetxController {
  final HotelDetailUseCase useCase;
  final int hotelId;
  RoomTypeController({required this.useCase, required this.hotelId});
  //-------------------------------------------//
  var roomTypeList = <RoomTypeEntity>[].obs;
  Rx<bool> isShowToolBarContent = true.obs;

  //-------------------------------------------//
  late final ScrollController scrollingController;
  int page = 1;
  RxBool isLoading = false.obs;
  RxBool isLoadingMore = false.obs;
  RxBool hasMoreData = true.obs;
  RxBool isRefreshing = false.obs;
  //-------------------------------------------//
  @override
  void onInit() {
    scrollingController = ScrollController();
    addScrollListener();
    fetchRoomTypes(id: hotelId);
    super.onInit();
  }

  //-------------------------------------------//
  Future<void> fetchRoomTypes({
    required int id,
    limit = DioClientService.limit,
  }) async {
    if (isLoading.value) return;
    page = 1;
    isLoading(true);
    await Future.delayed(Duration(seconds: 5));
    final response = await useCase.getRoomType(
      id: id,
      page: page,
      limit: limit,
    );
    roomTypeList.assignAll(response.data);
    isLoading(false);
    hasMoreData(response.pagination.page < response.pagination.lastPage);
  }

  //-------------------------------------------//
  Future<void> loadMoreData({
    required int id,
    int limit = DioClientService.limit,
  }) async {
    int nextPage = page + 1;
    if (isLoadingMore.value || !hasMoreData.value || isRefreshing.value) return;
    print("call laod more method");
    isLoadingMore(true);
    await Future.delayed(Duration(seconds: 5));
    final response = await useCase.getRoomType(
      id: id,
      page: nextPage,
      limit: limit,
    );
    roomTypeList.addAll(response.data);
    page = nextPage;
    hasMoreData(response.pagination.page < response.pagination.lastPage);
    isLoadingMore(false);
  }

  //-------------------------------------------//
  Future<void> onRefresh() async {
    print("call refresh");
    if (isRefreshing.value || isLoadingMore.value) return;
    isRefreshing(true);
    await fetchRoomTypes(id: hotelId);
    scrollingController.animateTo(
      0,
      duration: Duration(milliseconds: 200),
      curve: Curves.easeInOut,
    );
    isRefreshing(false);
  }
  //-------------------------------------------//

  void addScrollListener() {
    scrollingController.addListener(() {
      if (scrollingController.position.pixels < 100) {
        isShowToolBarContent(true);
      } else {
        isShowToolBarContent(false);
      }
      if (!hasMoreData.value || isLoadingMore.value || isRefreshing.value)
        return;
      if (scrollingController.position.pixels >=
          scrollingController.position.maxScrollExtent - 90) {
        print("pass position we detect");
        loadMoreData(id: hotelId);
      }
    });
  }
}
