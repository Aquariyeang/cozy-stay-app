import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HotelDetailController extends GetxController {
  late final ScrollController scrollController;
  Rx<bool> isShowToolBarContent = true.obs;

  @override
  void onInit() {
    scrollController = ScrollController();
    scrollController.addListener(() {
      print("Scrolling");
      if (scrollController.position.pixels < 100) {
        isShowToolBarContent(true);
      } else {
        isShowToolBarContent(false);
      }
    });
    super.onInit();
  }
}
