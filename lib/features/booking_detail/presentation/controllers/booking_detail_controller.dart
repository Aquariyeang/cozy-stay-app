import 'package:cozy_stay/core/widgets/appbars/tool_bar_content_widget.dart';
import 'package:cozy_stay/features/booking_detail/domain/entities/booking_detail_entity.dart';
import 'package:cozy_stay/features/booking_detail/domain/use_case/booking_detail_use_case.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class BookingDetailController extends GetxController {
  final BookingDetailUseCase bookingDetailUseCase;
  BookingDetailController({required this.bookingDetailUseCase});
  //-------------------------------------------//
  late ToolBarContentController toolBarContentController;
  late ScrollController scrollController;

  RxBool isLoading = false.obs;
  late BookingDetailEntity bookingDetail;

  Future<void> getBookingDetail({required int bookingId}) async {
    isLoading(true);
    final response = await bookingDetailUseCase.getBookingDetail(
      bookingId: bookingId,
    );
    bookingDetail = response;
    isLoading(false);
  }

  void addScrollEventListener() {
    toolBarContentController = ToolBarContentController();
    scrollController = ScrollController();
    scrollController.addListener(() {
      if (scrollController.position.pixels > 80) {
        toolBarContentController.isShowToolBarContent(true);
      } else {
        toolBarContentController.isShowToolBarContent(false);
      }
    });
  }

  @override
  void onInit() {
    addScrollEventListener();
    super.onInit();
  }
}
