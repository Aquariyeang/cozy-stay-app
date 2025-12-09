import 'package:cached_network_image/cached_network_image.dart';
import 'package:cozy_stay/core/utils/extensions/size_ext.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';
import '../../../../core/widgets/spacing/spacing.dart';

class HotelHeaderSection extends StatelessWidget {
  const HotelHeaderSection({
    super.key,
    required this.cover,
    required this.profile,
    required this.hotelName,
  });

  final String cover;
  final String profile;
  final String hotelName;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CachedNetworkImage(
          imageUrl: cover,
          fit: BoxFit.cover,
          width: double.infinity,
          height: CustomSizing.hotelCoverHeight,
        ),
        AspectRatio(
          aspectRatio: 6 / 1,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                top: -60.scale(context),
                left: 20,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    CircleAvatar(
                      radius: 60.scale(context),
                      backgroundColor: MyColor.white,
                      backgroundImage: CachedNetworkImageProvider(profile),
                    ),
                    SpaceX(),
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(
                        vertical: 20,
                        horizontal: 10,
                      ),
                      child: Text(hotelName, style: context.txt.titleLarge),
                    ),
                    SizedBox(width: 900, child: Divider()),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
