import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/constants/images.dart';
import '../../../../core/utils/helpers/size_calculator.dart';

class HotelDetailPage extends StatelessWidget {
  HotelDetailPage({super.key});

  final args = Get.arguments;

  late final hotelImage = args['hotel_image'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            leading: IconButton(
              onPressed: () {
                Get.back();
              },
              icon: SvgPicture.asset(MyImageAsset.backIcon),
            ),
            pinned: true,
            backgroundColor: MyColor.white,
            surfaceTintColor: MyColor.white,
            expandedHeight: MyCalculator.getScreenHeight(15),
            flexibleSpace: Stack(
              clipBehavior: Clip.none,
              children: [
                CachedNetworkImage(
                  imageUrl: hotelImage,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
                Positioned(
                  bottom: -60,
                  left: 20,
                  child: CircleAvatar(
                    radius: 60,
                    backgroundColor: MyColor.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
