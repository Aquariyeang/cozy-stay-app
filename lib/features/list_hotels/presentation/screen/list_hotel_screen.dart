import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/widgets/shimmer/shimmer_widget.dart';
import 'package:cozy_stay/features/list_hotels/controllers/list_hotel_controller.dart';
import 'package:cozy_stay/features/list_hotels/presentation/widgets/list_hotel_shimmer.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../../../core/utils/constants/enum.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';
import '../../../../core/widgets/appbars/sliver_image_app_bar.dart';
import '../../../../core/widgets/images/rounded_image.dart';
import '../../../../core/widgets/spacing/spacing.dart';

class ListHotelScreen extends StatefulWidget {
  ListHotelScreen({super.key});

  @override
  State<ListHotelScreen> createState() => _ListHotelScreenState();
}

class _ListHotelScreenState extends State<ListHotelScreen> {
  final args = Get.arguments;

  late final provinceImage = args['province_image'];

  late final name = args['name'];

  late final id = args['id'];

  final controller = Get.find<ListHotelController>();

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
                image: provinceImage,
                imageAsset: '',
                imageType: ImageType.network,
                title: name,
              ),
              SliverToBoxAdapter(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        return ListHotelShimmerWidget();
                      },
                    );
                  }
                  return ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: controller.hotelInfo.length,
                    itemBuilder: (context, index) {
                      final data = controller.hotelInfo[index];
                      return Padding(
                        padding: PaddingCustom.lgPadding,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RoundedImage(
                              width: 100,
                              height: 100,
                              fit: BoxFit.cover,
                              padding: 0,
                              imageType: ImageType.network,
                              image: data.hotelImage,
                            ),
                            SpaceX(),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  data.name.toString(),
                                  style: context.txt.titleSmall,
                                ),
                                Text(data.address.toString()),
                                ShimmerWidget(
                                  height: 20,
                                  width: 100,
                                  radius: 12,
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
