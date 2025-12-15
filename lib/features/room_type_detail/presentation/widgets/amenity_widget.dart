import 'package:cozy_stay/core/utils/constants/colors.dart';
import 'package:cozy_stay/core/utils/extensions/color_theme_ext.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/shadow.dart';
import '../../../../core/utils/entities/amenity_entity.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';
import '../../../../core/widgets/spacing/spacing.dart';

class AmenityWidget extends StatelessWidget {
  AmenityWidget({super.key, required this.amenityList});

  final List<AmenityEntity> amenityList;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Amenities", style: context.txt.titleMedium),
        SpaceY(),
        Wrap(
          spacing: CustomSpacing.largeSpacing,
          alignment: WrapAlignment.start,
          children: List.generate(amenityList.length, (index) {
            final item = amenityList[index];
            return Column(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  padding: PaddingCustom.xsPadding,
                  decoration: BoxDecoration(
                    color: context.card,
                    shape: BoxShape.circle,
                    boxShadow: [?context.isDark ? null : MyShadow.shadow2],
                  ),
                  child: SvgPicture.network(
                    item.icon,
                    color: context.adaptive(
                      light: MyColor.mazarineBlue,
                      dark: MyColor.blueBerrySoda,
                    ),
                  ),
                ),
                SpaceY(height: CommonSize.sm),
                Text(item.name, style: context.txt.bodyMedium),
              ],
            );
          }),
        ),
      ],
    );
  }
}
