import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/constants/enum.dart';
import 'package:cozy_stay/core/utils/constants/images.dart';
import 'package:cozy_stay/core/widgets/curve_edge/curve_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../core/utils/extensions/text_theme_ext.dart';
import '../../../core/widgets/templates/primary_layout.dart';

class SaveScreen extends StatelessWidget {
  const SaveScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return MyPrimaryLayout(
      showBackIcon: true,
      title: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        decoration: BoxDecoration(
          color: CupertinoColors.black.withOpacity(0.5),
          borderRadius: BorderRadius.circular(3),
          border: BoxBorder.fromLTRB(
            left: BorderSide(width: 7, color: Colors.white),
          ),
        ),
        child: Text(
          "Angkor",
          style: context.txt.titleSmall!.apply(color: Colors.white),
        ),
      ),
      curveImage: MyCurveImage(
        imageType: ImageType.asset,
        image: MyImageAsset.angkor,
        fit: BoxFit.cover,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Hello bro", style: context.txt.titleLarge),
          Container(height: 1000),
        ],
      ),
    );
  }
}
