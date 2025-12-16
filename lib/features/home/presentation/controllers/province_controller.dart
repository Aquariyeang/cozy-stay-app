import 'package:cozy_stay/core/widgets/appbars/tool_bar_content_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import '../../domain/entities/province_entity.dart';
import '../../domain/usecases/home_use_cases.dart';

class ProvinceController extends GetxController {
  final HomeUseCase useCase;
  ProvinceController({required this.useCase});

  late ScrollController scrollController;
  late ToolBarContentController toolBarContentController;

  int page = 1;
  RxBool isLoading = false.obs;
  RxBool isLoadingMore = false.obs;
  RxBool hasMoreData = true.obs;
  RxBool isRefreshing = false.obs;

  var provinceList = <ProvinceEntity>[].obs;

  // ------------------------- Fetch first page ------------------------------ //
  Future<void> fetchAllProvince() async {
    isLoading(true);

    await Future.delayed(Duration(seconds: 7));
    final result = await useCase.getProvincesList(page: 1);

    page = 1;
    provinceList.assignAll(result.provinces);

    hasMoreData(result.pagination.page < result.pagination.lastPage);

    isLoading(false);
  }

  // ------------------------ Fetch next pages ------------------------------- //
  Future<void> fetchMoreProvince() async {
    print("Calling");
    if (isLoadingMore.value || !hasMoreData.value) return;

    isLoadingMore(true);

    final nextPage = page + 1;
    await Future.delayed(Duration(seconds: 2));
    final result = await useCase.getProvincesList(page: nextPage);

    // append new items
    provinceList.addAll(result.provinces);

    // update pagination
    page = nextPage;
    hasMoreData(result.pagination.page < result.pagination.lastPage);
    isLoadingMore(false);
  }

  // ----------------------------- Refresh ----------------------------------- //
  Future<void> onRefresh() async {
    if (isRefreshing.value) return;

    isRefreshing(true);
    await fetchAllProvince();
    scrollController.animateTo(
      0,
      duration: Duration(milliseconds: 200),
      curve: Curves.easeInOut,
    );

    isRefreshing(false);
  }

  // ------------------------- Scroll listener ------------------------------- //
  void addScrollListener() {
    scrollController.addListener(() {
      if (scrollController.position.pixels > 50) {
        toolBarContentController.isShowToolBarContent(true);
      } else {
        toolBarContentController.isShowToolBarContent(false);
      }
      if (!hasMoreData.value || isLoadingMore.value) return;
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        fetchMoreProvince();
      }
    });
  }

  @override
  void onInit() {
    scrollController = ScrollController();
    toolBarContentController = ToolBarContentController();
    addScrollListener();
    fetchAllProvince();
    super.onInit();
  }
}
