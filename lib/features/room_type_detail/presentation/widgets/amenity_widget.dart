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
          spacing: 20,
          alignment: WrapAlignment.start,
          children: List.generate(amenityList.length, (index) {
            final item = amenityList[index];
            return Column(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  padding: PaddingCustom.mdPadding,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [MyShadow.shadow2],
                  ),
                  child: SvgPicture.network(item.icon),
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
