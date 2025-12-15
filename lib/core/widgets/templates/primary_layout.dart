import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/constants/images.dart';
import 'package:cozy_stay/core/widgets/icons/svg_icon.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import '../../utils/constants/colors.dart';
import '../../utils/extensions/text_theme_ext.dart';
import '../../utils/helpers/size_calculator.dart';
import '../../utils/theme/theme_controller.dart';
import '../curve_edge/curve_image.dart';

class MyPrimaryLayout extends StatelessWidget {
  MyPrimaryLayout({
    super.key,
    required this.child,
    this.title,
    this.applyEdge = true,
    this.showBackIcon = false,
    required this.curveImage,
    this.NavID,
  });
  Widget child;
  bool applyEdge;
  Widget? title;
  MyCurveImage curveImage;
  bool showBackIcon;
  int? NavID;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: CustomScrollView(
        slivers: [
          //--------------SliverAppBar-------------//
          SliverAppBar(
            pinned: true,
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            surfaceTintColor: MyColor.white,
            expandedHeight: MyCalculator.getScreenHeight(12),
            toolbarHeight: 50,
            collapsedHeight: 70,
            title: title,
            centerTitle: false,
            leading: showBackIcon
                ? IconButton(
                    onPressed: () {
                      Get.back(id: NavID);
                    },
                    icon: MySvgIcon(
                      assetIcon: MyImageAsset.backIcon,
                      size: IconSize.semiBig,
                    ),
                  )
                : null,
            //--------------CurveAngkorImage-------------//
            flexibleSpace: curveImage,
          ),

          //--------------BoxAdapter-------------//
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: child,
            ),
          ),
        ],
      ),
    );
  }
}
