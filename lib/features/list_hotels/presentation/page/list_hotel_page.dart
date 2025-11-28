import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/constants/colors.dart';
import 'package:cozy_stay/core/utils/constants/navigation_id.dart';
import 'package:cozy_stay/core/widgets/curve_edge/curve_image.dart';
import 'package:cozy_stay/core/widgets/templates/layout_selector.dart';
import 'package:cozy_stay/core/widgets/templates/primary_layout.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../../../core/utils/constants/enum.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';
import '../../../../core/widgets/appbars/sliver_image_app_bar.dart';
import '../controllers/list_hotel_controller.dart';
import '../widgets/list_hotel_widget.dart';
import '../widgets/province_title_tag.dart';

class ListHotelPage extends StatefulWidget {
  final Map<String, dynamic> arguments;
  ListHotelPage({super.key, required this.arguments});
  @override
  State<ListHotelPage> createState() => _ListHotelPage();
}

class _ListHotelPage extends State<ListHotelPage> {
  late final name = widget.arguments['provinceName'];
  late final id = widget.arguments['provinceId'];
  late final provinceImage = widget.arguments['provinceImage'];

  late final controller = Get.find<ListHotelController>();

  @override
  void initState() {
    controller.fetchHotelInfoByProvinceId(id);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MyPrimaryLayout(
      showBackIcon: true,
      NavID: MyNavIDs.home,
      curveImage: MyCurveImage(
        imageType: ImageType.network,
        image: provinceImage,
        fit: BoxFit.cover,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProvinceTitleTag(name: name),

          ListHotelWidget(controller: controller),
        ],
      ),
    );
  }
}

// Scaffold(
// body: Center(
// child: ConstrainedBox(
// constraints: BoxConstraints(maxWidth: 1000),
// child: CustomScrollView(
// slivers: [
// SliverImageAppBar(
// navID: MyNavIDs.home,
// image: provinceImage,
// imageAsset: '',
// imageType: ImageType.network,
// title: name,
// ),
// SliverToBoxAdapter(
// child: ListHotelWidget(controller: controller),
// ),
// ],
// ),
// ),
// ),
// )
