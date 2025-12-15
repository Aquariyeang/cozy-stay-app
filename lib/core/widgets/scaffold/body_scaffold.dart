import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/constants/colors.dart';
import '../../utils/controllers/loading_controller.dart';
import 'loading_page.dart';

class BodyScaffold extends StatelessWidget {
  final Widget child;
  final Widget floatingActionButton;
  final Widget bottomNavigationBar;
  final Widget endDrawer;
  final void Function(bool isOpened)? onEndDrawerChanged;
  BodyScaffold({
    super.key,
    required this.child,
    this.floatingActionButton = const SizedBox.shrink(),
    this.bottomNavigationBar = const SizedBox.shrink(),
    this.endDrawer = const SizedBox.shrink(),
    this.onEndDrawerChanged,
  });

  final loading = Get.find<LoadingController>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: Stack(
          children: [
            ///Main content
            Column(
              children: [
                Expanded(child: child),

                ///Padding from Android bottom navigation bar
                // SizedBox(height: MediaQuery.of(context).padding.bottom)
              ],
            ),

            ///Blur background with loading indicator
            Obx(() {
              return loading.isLoading.value
                  ? LoadingPage(color: MyColor.primary)
                  : SizedBox.shrink();
            }),
          ],
        ),
        floatingActionButton: floatingActionButton,
        bottomNavigationBar: SafeArea(child: bottomNavigationBar),
        endDrawer: endDrawer,
        onEndDrawerChanged: onEndDrawerChanged,
      ),
    );
  }
}
