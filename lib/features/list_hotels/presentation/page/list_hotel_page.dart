import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/constants/navigation_id.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../../../core/utils/constants/enum.dart';
import '../../../../core/widgets/appbars/sliver_image_app_bar.dart';
import '../controllers/list_hotel_controller.dart';
import '../widgets/list_hotel_widget.dart';

class ListHotelPage extends StatefulWidget {
  final Map<String, dynamic> arguments;
  ListHotelPage({super.key, required this.arguments});
  @override
  State<ListHotelPage> createState() => _ListHotelPage();
}

class _ListHotelPage extends State<ListHotelPage> {
  late final name = widget.arguments['province_name'];
  late final id = widget.arguments['id'];
  late final provinceImage = widget.arguments['province_image'];

  late final controller = Get.find<ListHotelController>();

  @override
  void initState() {
    controller.fetchHotelInfoByProvinceId(id);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 1000),
          child: CustomScrollView(
            slivers: [
              SliverImageAppBar(
                navID: MyNavIDs.home,
                image: provinceImage,
                imageAsset: '',
                imageType: ImageType.network,
                title: name,
              ),
              SliverToBoxAdapter(
                child: ListHotelWidget(controller: controller),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
