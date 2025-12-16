import 'package:cached_network_image/cached_network_image.dart';
import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/extensions/size_ext.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';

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
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(RadiusCustom.lgRadius),
            child: AspectRatio(
              aspectRatio: 1 / 1.22,
              child: CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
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
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(50),
                  bottomLeft: Radius.circular(RadiusCustom.lgRadius),
                  bottomRight: Radius.circular(RadiusCustom.lgRadius),
                ),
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
