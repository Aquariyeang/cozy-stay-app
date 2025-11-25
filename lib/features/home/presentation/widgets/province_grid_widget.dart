import 'package:cached_network_image/cached_network_image.dart';
import 'package:cozy_stay/core/utils/constants/navigation_id.dart';
import 'package:cozy_stay/features/home/presentation/widgets/shimmers.dart';
import 'package:cozy_stay/routes/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/extensions/size_ext.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';
import '../controllers/province_controller.dart';

class ProvinceGridWidget extends StatelessWidget {
  ProvinceGridWidget({super.key, required this.controller});
  ProvinceController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return ProvinceCardShimmer();
      }

      return GridView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          crossAxisCount: 2,
        ),
        itemCount: controller.provinceList.length,
        itemBuilder: (context, index) {
          final data = controller.provinceList[index];
          return ProvinceCard(
            imageUrl: data.image.toString(),
            provinceName: data.name.toString(),
            onTap: () {
              Get.toNamed(
                MyRoute.listHotel,
                id: MyNavIDs.home,
                arguments: <String, dynamic>{
                  'id': data.id,
                  'province_image': data.image,
                  'province_name': data.name,
                },
              );
            },
          );
        },
      );
    });
  }
}

class ProvinceCard extends StatelessWidget {
  ProvinceCard({
    super.key,
    required this.imageUrl,
    required this.provinceName,
    this.onTap,
  });
  String imageUrl;
  String provinceName;
  void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          //-----------------Province Image-----------------//
          CachedNetworkImage(
            imageUrl: imageUrl,
            fit: BoxFit.cover,
            width: double.infinity,
          ),
          Positioned(
            right: 0,
            left: 0,
            bottom: 0,
            //-----------------Black Container-----------------//
            child: Container(
              height: 40.scale(context),
              decoration: BoxDecoration(
                color: MyColor.black.withOpacity(0.6),
                borderRadius: BorderRadius.only(topRight: Radius.circular(50)),
              ),
              child: Stack(
                children: [
                  Positioned(
                    bottom: 7,
                    left: 7,
                    //-----------------Province Name-----------------//
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 5,
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        color: MyColor.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(5.scale(context)),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        provinceName,
                        style: context.txt.bodyMedium!.apply(
                          color: MyColor.white,
                          fontWeightDelta: 1,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
